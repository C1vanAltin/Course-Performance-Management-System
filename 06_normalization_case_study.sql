USE course_performance_db;
SET NAMES utf8mb4;

DROP TABLE IF EXISTS NF_SCORE;
DROP TABLE IF EXISTS NF_ASSESSMENT;
DROP TABLE IF EXISTS NF_COURSE;
DROP TABLE IF EXISTS NF_STUDENT;
DROP TABLE IF EXISTS NF_FLAT_GRADE_SHEET;

-- 1. NF_FLAT_GRADE_SHEET (flat table, 11 attributes, 24 rows)

CREATE TABLE NF_FLAT_GRADE_SHEET (
    student_no VARCHAR(20) NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(15) NOT NULL,
    course_name VARCHAR(120) NOT NULL,
    credits TINYINT UNSIGNED NOT NULL,
    term_name VARCHAR(50) NOT NULL,
    section_no INT UNSIGNED NOT NULL,
    assessment_title VARCHAR(80) NOT NULL,
    max_score DECIMAL(6,2) NOT NULL,
    weight_percent DECIMAL(5,2) NOT NULL,
    raw_score DECIMAL(6,2) NOT NULL
);

INSERT INTO NF_FLAT_GRADE_SHEET VALUES
('24070001097', 'Mert Nazcan', 'SE 2230', 'Database Systems', 6, '2026-2027 Fall', 1, 'Quiz 1', 100.00, 10.00, 85.00),
('24070001097', 'Mert Nazcan', 'SE 2230', 'Database Systems', 6, '2026-2027 Fall', 1, 'Midterm Exam', 100.00, 25.00, 78.50),
('24070001097', 'Mert Nazcan', 'SE 2230', 'Database Systems', 6, '2026-2027 Fall', 1, 'Final Exam', 100.00, 40.00, 88.00),
('24070001011', 'Civan Altın', 'SE 2230', 'Database Systems', 6, '2026-2027 Fall', 1, 'Quiz 1', 100.00, 10.00, 92.00),
('24070001011', 'Civan Altın', 'SE 2230', 'Database Systems', 6, '2026-2027 Fall', 1, 'Midterm Exam', 100.00, 25.00, 81.00),
('24070001011', 'Civan Altın', 'SE 2230', 'Database Systems', 6, '2026-2027 Fall', 1, 'Final Exam', 100.00, 40.00, 75.50),
('23070001052', 'Arda Kılıç', 'SE 2230', 'Database Systems', 6, '2026-2027 Fall', 1, 'Quiz 1', 100.00, 10.00, 70.00),
('23070001052', 'Arda Kılıç', 'SE 2230', 'Database Systems', 6, '2026-2027 Fall', 1, 'Midterm Exam', 100.00, 25.00, 66.00),
('23070001052', 'Arda Kılıç', 'SE 2230', 'Database Systems', 6, '2026-2027 Fall', 1, 'Final Exam', 100.00, 40.00, 90.00),
('24070001012', 'Elif Yılmaz', 'SE 2230', 'Database Systems', 6, '2026-2027 Fall', 1, 'Quiz 1', 100.00, 10.00, 55.00),
('24070001012', 'Elif Yılmaz', 'SE 2230', 'Database Systems', 6, '2026-2027 Fall', 1, 'Midterm Exam', 100.00, 25.00, 62.50),
('24070001012', 'Elif Yılmaz', 'SE 2230', 'Database Systems', 6, '2026-2027 Fall', 1, 'Final Exam', 100.00, 40.00, 71.00),
('24070001097', 'Mert Nazcan', 'COMP 3315', 'Computer Organization', 5, '2026-2027 Fall', 1, 'Midterm Exam', 100.00, 40.00, 74.00),
('24070001097', 'Mert Nazcan', 'COMP 3315', 'Computer Organization', 5, '2026-2027 Fall', 1, 'Final Exam', 100.00, 60.00, 80.00),
('24070001011', 'Civan Altın', 'COMP 3315', 'Computer Organization', 5, '2026-2027 Fall', 1, 'Midterm Exam', 100.00, 40.00, 68.00),
('24070001011', 'Civan Altın', 'COMP 3315', 'Computer Organization', 5, '2026-2027 Fall', 1, 'Final Exam', 100.00, 60.00, 59.00),
('24070001013', 'Burak Demir', 'COMP 3315', 'Computer Organization', 5, '2026-2027 Fall', 1, 'Midterm Exam', 100.00, 40.00, 88.00),
('24070001013', 'Burak Demir', 'COMP 3315', 'Computer Organization', 5, '2026-2027 Fall', 1, 'Final Exam', 100.00, 60.00, 91.50),
('23070001052', 'Arda Kılıç', 'MATH 2255', 'Linear Algebra', 5, '2026-2027 Fall', 1, 'Midterm Exam', 100.00, 40.00, 45.00),
('23070001052', 'Arda Kılıç', 'MATH 2255', 'Linear Algebra', 5, '2026-2027 Fall', 1, 'Final Exam', 100.00, 60.00, 63.00),
('24070001012', 'Elif Yılmaz', 'MATH 2255', 'Linear Algebra', 5, '2026-2027 Fall', 1, 'Midterm Exam', 100.00, 40.00, 77.00),
('24070001012', 'Elif Yılmaz', 'MATH 2255', 'Linear Algebra', 5, '2026-2027 Fall', 1, 'Final Exam', 100.00, 60.00, 84.00),
('24070001013', 'Burak Demir', 'MATH 2255', 'Linear Algebra', 5, '2026-2027 Fall', 1, 'Midterm Exam', 100.00, 40.00, 58.00),
('24070001013', 'Burak Demir', 'MATH 2255', 'Linear Algebra', 5, '2026-2027 Fall', 1, 'Final Exam', 100.00, 60.00, 49.50);

-- 2. FD checks (each query should return an empty result)

-- FD1: student_no -> student_name
SELECT student_no
FROM NF_FLAT_GRADE_SHEET
GROUP BY student_no
HAVING COUNT(DISTINCT student_name) > 1;

-- FD2: course_code -> course_name, credits
SELECT course_code
FROM NF_FLAT_GRADE_SHEET
GROUP BY course_code
HAVING COUNT(DISTINCT course_name, credits) > 1;

-- FD3: course_code, term_name, section_no, assessment_title -> max_score, weight_percent
SELECT course_code, term_name, section_no, assessment_title
FROM NF_FLAT_GRADE_SHEET
GROUP BY course_code, term_name, section_no, assessment_title
HAVING COUNT(DISTINCT max_score, weight_percent) > 1;

-- Candidate key: student_no, course_code, term_name, section_no, assessment_title
SELECT student_no, course_code, term_name, section_no, assessment_title
FROM NF_FLAT_GRADE_SHEET
GROUP BY student_no, course_code, term_name, section_no, assessment_title
HAVING COUNT(*) > 1;

-- 3. BCNF decomposition (R1..R4)

CREATE TABLE NF_STUDENT (
    student_no VARCHAR(20) NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (student_no)
);

CREATE TABLE NF_COURSE (
    course_code VARCHAR(15) NOT NULL,
    course_name VARCHAR(120) NOT NULL,
    credits TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY (course_code),
    CONSTRAINT chk_nf_course_credits CHECK (credits > 0)
);

CREATE TABLE NF_ASSESSMENT (
    course_code VARCHAR(15) NOT NULL,
    term_name VARCHAR(50) NOT NULL,
    section_no INT UNSIGNED NOT NULL,
    assessment_title VARCHAR(80) NOT NULL,
    max_score DECIMAL(6,2) NOT NULL,
    weight_percent DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (course_code, term_name, section_no, assessment_title),
    CONSTRAINT fk_nf_assessment_course FOREIGN KEY (course_code)
        REFERENCES NF_COURSE(course_code),
    CONSTRAINT chk_nf_assessment_max CHECK (max_score > 0),
    CONSTRAINT chk_nf_assessment_weight CHECK (weight_percent > 0 AND weight_percent <= 100)
);

CREATE TABLE NF_SCORE (
    student_no VARCHAR(20) NOT NULL,
    course_code VARCHAR(15) NOT NULL,
    term_name VARCHAR(50) NOT NULL,
    section_no INT UNSIGNED NOT NULL,
    assessment_title VARCHAR(80) NOT NULL,
    raw_score DECIMAL(6,2) NOT NULL,
    PRIMARY KEY (student_no, course_code, term_name, section_no, assessment_title),
    CONSTRAINT fk_nf_score_student FOREIGN KEY (student_no)
        REFERENCES NF_STUDENT(student_no),
    CONSTRAINT fk_nf_score_assessment FOREIGN KEY (course_code, term_name, section_no, assessment_title)
        REFERENCES NF_ASSESSMENT(course_code, term_name, section_no, assessment_title),
    CONSTRAINT chk_nf_score_raw CHECK (raw_score >= 0)
);

-- 4. Load decomposed tables with INSERT ... SELECT DISTINCT

INSERT INTO NF_STUDENT (student_no, student_name)
SELECT DISTINCT student_no, student_name
FROM NF_FLAT_GRADE_SHEET;

INSERT INTO NF_COURSE (course_code, course_name, credits)
SELECT DISTINCT course_code, course_name, credits
FROM NF_FLAT_GRADE_SHEET;

INSERT INTO NF_ASSESSMENT (course_code, term_name, section_no, assessment_title, max_score, weight_percent)
SELECT DISTINCT course_code, term_name, section_no, assessment_title, max_score, weight_percent
FROM NF_FLAT_GRADE_SHEET;

INSERT INTO NF_SCORE (student_no, course_code, term_name, section_no, assessment_title, raw_score)
SELECT DISTINCT student_no, course_code, term_name, section_no, assessment_title, raw_score
FROM NF_FLAT_GRADE_SHEET;

-- Row counts
SELECT 'NF_FLAT_GRADE_SHEET' AS table_name, COUNT(*) AS row_count FROM NF_FLAT_GRADE_SHEET
UNION ALL SELECT 'NF_STUDENT', COUNT(*) FROM NF_STUDENT
UNION ALL SELECT 'NF_COURSE', COUNT(*) FROM NF_COURSE
UNION ALL SELECT 'NF_ASSESSMENT', COUNT(*) FROM NF_ASSESSMENT
UNION ALL SELECT 'NF_SCORE', COUNT(*) FROM NF_SCORE;

-- 5. Lossless-join check (join back and compare with the flat table)

CREATE OR REPLACE VIEW NF_REJOINED AS
SELECT s.student_no, st.student_name,
       s.course_code, c.course_name, c.credits,
       s.term_name, s.section_no, s.assessment_title,
       a.max_score, a.weight_percent,
       s.raw_score
FROM NF_SCORE s
JOIN NF_STUDENT st ON st.student_no = s.student_no
JOIN NF_COURSE c ON c.course_code = s.course_code
JOIN NF_ASSESSMENT a ON a.course_code = s.course_code
        AND a.term_name = s.term_name
        AND a.section_no = s.section_no
        AND a.assessment_title = s.assessment_title;

-- Row count comparison
SELECT (SELECT COUNT(*) FROM NF_FLAT_GRADE_SHEET) AS flat_rows,
       (SELECT COUNT(*) FROM NF_REJOINED) AS rejoined_rows;

-- Rows missing after the join
SELECT COUNT(*) AS missing_rows
FROM NF_FLAT_GRADE_SHEET f
WHERE NOT EXISTS (
    SELECT 1 FROM NF_REJOINED r
    WHERE r.student_no = f.student_no AND r.student_name = f.student_name
      AND r.course_code = f.course_code AND r.course_name = f.course_name
      AND r.credits = f.credits AND r.term_name = f.term_name
      AND r.section_no = f.section_no AND r.assessment_title = f.assessment_title
      AND r.max_score = f.max_score AND r.weight_percent = f.weight_percent
      AND r.raw_score = f.raw_score);

-- Spurious rows created by the join
SELECT COUNT(*) AS spurious_rows
FROM NF_REJOINED r
WHERE NOT EXISTS (
    SELECT 1 FROM NF_FLAT_GRADE_SHEET f
    WHERE r.student_no = f.student_no AND r.student_name = f.student_name
      AND r.course_code = f.course_code AND r.course_name = f.course_name
      AND r.credits = f.credits AND r.term_name = f.term_name
      AND r.section_no = f.section_no AND r.assessment_title = f.assessment_title
      AND r.max_score = f.max_score AND r.weight_percent = f.weight_percent
      AND r.raw_score = f.raw_score);
