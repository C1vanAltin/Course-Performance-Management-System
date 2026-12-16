USE course_performance_db;
-- AUDIT LOG TABLE
CREATE TABLE IF NOT EXISTS SCORE_AUDIT_LOG (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    action_type VARCHAR(10) NOT NULL,
    student_person_id INT NOT NULL,
    assessment_id INT NOT NULL,
    old_score DECIMAL(6, 2) NULL,
    new_score DECIMAL(6, 2) NOT NULL,
    changed_by VARCHAR(100) NOT NULL,
    changed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);



-- View 1 (Hides sensitive columns: hides email, staff_no/student_no, and individual raw scores)
CREATE OR REPLACE VIEW vw_public_section_performance AS
SELECT 
    s.course_code,
    c.course_name,
    t.term_name,
    s.section_no,
    s.classroom,
    CONCAT(i.title, ' ', p.full_name) AS instructor_display,
    COUNT(DISTINCT e.student_person_id) AS enrolled_students,
    ROUND(AVG((tk.raw_score / a.max_score) * 100), 2) AS avg_percentage_score
FROM SECTION s
JOIN COURSE c ON s.course_code = c.course_code
JOIN TERM t ON s.term_id = t.term_id
LEFT JOIN TEACHES tch ON s.course_code = tch.course_code 
    AND s.term_id = tch.term_id AND s.section_no = tch.section_no
LEFT JOIN INSTRUCTOR i ON tch.instructor_person_id = i.person_id
LEFT JOIN PERSON p ON i.person_id = p.person_id
LEFT JOIN ENROLLS e ON s.course_code = e.course_code 
    AND s.term_id = e.term_id AND s.section_no = e.section_no
LEFT JOIN ASSESSMENT a ON s.course_code = a.course_code 
    AND s.term_id = a.term_id AND s.section_no = a.section_no
LEFT JOIN TAKES tk ON a.assessment_id = tk.assessment_id 
    AND tk.student_person_id = e.student_person_id
GROUP BY s.course_code, c.course_name, t.term_name, s.section_no, s.classroom, i.title, p.full_name;

-- View 2 (Computed weighted totals and final letter grades per student & section)
CREATE OR REPLACE VIEW vw_student_final_grades AS
WITH WeightedTotals AS (
    SELECT 
        e.student_person_id,
        st.student_no,
        p.full_name AS student_name,
        e.course_code,
        c.course_name,
        e.term_id,
        t.term_name,
        e.section_no,
        ROUND(COALESCE(SUM((tk.raw_score / a.max_score) * a.weight_percent), 0), 2) AS weighted_total
    FROM ENROLLS e
    JOIN STUDENT st ON e.student_person_id = st.person_id
    JOIN PERSON p ON st.person_id = p.person_id
    JOIN COURSE c ON e.course_code = c.course_code
    JOIN TERM t ON e.term_id = t.term_id
    LEFT JOIN ASSESSMENT a ON e.course_code = a.course_code 
        AND e.term_id = a.term_id AND e.section_no = a.section_no
    LEFT JOIN TAKES tk ON tk.student_person_id = e.student_person_id 
        AND tk.assessment_id = a.assessment_id
    GROUP BY e.student_person_id, st.student_no, p.full_name, e.course_code, c.course_name, e.term_id, t.term_name, e.section_no
)
SELECT 
    wt.*,
    COALESCE(gc.grade_letter, 'N/A') AS letter_grade
FROM WeightedTotals wt
LEFT JOIN GRADE_CUTOFF gc ON gc.course_code = wt.course_code
    AND gc.term_id = wt.term_id
    AND gc.section_no = wt.section_no
    AND wt.weighted_total BETWEEN gc.min_score AND gc.max_score;

-- View 3 (Detailed assessment breakdown for transcript / student portal view)
CREATE OR REPLACE VIEW vw_assessment_score_details AS
SELECT 
    st.student_no,
    p.full_name AS student_name,
    a.course_code,
    a.term_id,
    a.section_no,
    a.title AS assessment_title,
    tk.raw_score,
    a.max_score,
    a.weight_percent,
    ROUND((tk.raw_score / a.max_score) * a.weight_percent, 2) AS weighted_points,
    tk.graded_at
FROM TAKES tk
JOIN STUDENT st ON tk.student_person_id = st.person_id
JOIN PERSON p ON st.person_id = p.person_id
JOIN ASSESSMENT a ON tk.assessment_id = a.assessment_id;


-- 2. STORED FUNCTION
DELIMITER //

CREATE FUNCTION fn_calculate_weighted_total(
    p_student_id INT,
    p_course_code VARCHAR(15),
    p_term_id INT,
    p_section_no INT UNSIGNED
)
RETURNS DECIMAL(5, 2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(5, 2);

    SELECT ROUND(COALESCE(SUM((tk.raw_score / a.max_score) * a.weight_percent), 0.00), 2)
    INTO v_total
    FROM ASSESSMENT a
    JOIN TAKES tk ON a.assessment_id = tk.assessment_id
    WHERE tk.student_person_id = p_student_id
      AND a.course_code = p_course_code
      AND a.term_id = p_term_id
      AND a.section_no = p_section_no;

    RETURN v_total;
END //
-- 3. STORED PROCEDURE

CREATE PROCEDURE sp_upsert_student_score(
    IN p_student_no VARCHAR(20),
    IN p_assessment_id INT,
    IN p_raw_score DECIMAL(6, 2)
)
BEGIN
    DECLARE v_student_id INT;

    SELECT person_id INTO v_student_id
    FROM STUDENT
    WHERE student_no = p_student_no;

    IF v_student_id IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Student number not found.';
    END IF;

    INSERT INTO TAKES (student_person_id, assessment_id, raw_score, graded_at)
    VALUES (v_student_id, p_assessment_id, p_raw_score, CURRENT_TIMESTAMP)
    ON DUPLICATE KEY UPDATE
        raw_score = VALUES(raw_score),
        graded_at = CURRENT_TIMESTAMP;
END //

-- 4. TRIGGERS

-- Trigger 1: Business Rule Enforcement (Cross-table validation before insert/update)
-- Ensures:  Student is actually enrolled in the section of that assessment and raw_score does not exceed ASSESSMENT.max_score
CREATE TRIGGER trg_validate_takes_before_insert
BEFORE INSERT ON TAKES
FOR EACH ROW
BEGIN
    DECLARE v_max_score DECIMAL(6, 2);
    DECLARE v_course_code VARCHAR(15);
    DECLARE v_term_id INT;
    DECLARE v_section_no INT UNSIGNED;
    DECLARE v_is_enrolled INT;

    SELECT max_score, course_code, term_id, section_no
    INTO v_max_score, v_course_code, v_term_id, v_section_no
    FROM ASSESSMENT
    WHERE assessment_id = NEW.assessment_id;

    IF NEW.raw_score > v_max_score THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Business Rule Violation: raw_score cannot exceed assessment max_score.';
    END IF;

    SELECT COUNT(*) INTO v_is_enrolled
    FROM ENROLLS
    WHERE student_person_id = NEW.student_person_id
      AND course_code = v_course_code
      AND term_id = v_term_id
      AND section_no = v_section_no;

    IF v_is_enrolled = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Business Rule Violation: Student is not enrolled in this course section.';
    END IF;
END //

-- Trigger 1b: Same business rule for UPDATE statements
-- (without it, a direct UPDATE TAKES SET raw_score = 150 ... would bypass the max_score rule)
CREATE TRIGGER trg_validate_takes_before_update
BEFORE UPDATE ON TAKES
FOR EACH ROW
BEGIN
    DECLARE v_max_score DECIMAL(6, 2);
    DECLARE v_course_code VARCHAR(15);
    DECLARE v_term_id INT;
    DECLARE v_section_no INT UNSIGNED;
    DECLARE v_is_enrolled INT;

    SELECT max_score, course_code, term_id, section_no
    INTO v_max_score, v_course_code, v_term_id, v_section_no
    FROM ASSESSMENT
    WHERE assessment_id = NEW.assessment_id;

    IF NEW.raw_score > v_max_score THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Business Rule Violation: raw_score cannot exceed assessment max_score.';
    END IF;

    SELECT COUNT(*) INTO v_is_enrolled
    FROM ENROLLS
    WHERE student_person_id = NEW.student_person_id
      AND course_code = v_course_code
      AND term_id = v_term_id
      AND section_no = v_section_no;

    IF v_is_enrolled = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Business Rule Violation: Student is not enrolled in this course section.';
    END IF;
END //

-- Trigger 2: Audit Log (Records every score update into SCORE_AUDIT_LOG)
CREATE TRIGGER trg_audit_score_update
AFTER UPDATE ON TAKES
FOR EACH ROW
BEGIN
    IF OLD.raw_score <> NEW.raw_score THEN
        INSERT INTO SCORE_AUDIT_LOG (
            action_type, student_person_id, assessment_id, old_score, new_score, changed_by
        )
        VALUES (
            -- USER() = the account that ran the UPDATE.
            -- (CURRENT_USER() inside a trigger returns the trigger DEFINER, e.g. root.)
            'UPDATE', NEW.student_person_id, NEW.assessment_id, OLD.raw_score, NEW.raw_score, USER()
        );
    END IF;
END //

DELIMITER ;
