USE course_performance_db;
-- Query 1: Which instructors teach which courses and sections, and in which classrooms?
SELECT c.course_code, c.course_name, t.section_no, s.classroom,
       i.title, p.full_name AS instructor_name, i.staff_no
FROM TEACHES t
JOIN INSTRUCTOR i ON t.instructor_person_id = i.person_id
JOIN PERSON p ON i.person_id = p.person_id
JOIN COURSE c ON t.course_code = c.course_code
JOIN SECTION s ON t.course_code = s.course_code
 AND t.term_id = s.term_id
AND t.section_no = s.section_no
WHERE t.term_id = 19
ORDER BY c.course_code, t.section_no;

-- Query 2: What is the itemized assessment score breakdown and weighted contribution for student Arda Kılıç (23070001052) in SE 2230 Section 1?
SELECT st.student_no, p.full_name, a.title AS assessment_title,
tk.raw_score, a.max_score, a.weight_percent,
ROUND((tk.raw_score / a.max_score) * a.weight_percent, 2) AS weighted_contribution
FROM TAKES tk
JOIN STUDENT st ON tk.student_person_id = st.person_id
JOIN PERSON p ON st.person_id = p.person_id
JOIN ASSESSMENT a ON tk.assessment_id = a.assessment_id
WHERE st.student_no = '23070001052'
AND a.course_code = 'SE 2230'
AND a.term_id = 19
AND a.section_no = 1
ORDER BY a.assessment_id;

-- Query 3: What is each student's total weighted score and assigned final letter grade in SE 2230 Section 1?
SELECT st.student_no, p.full_name,
ROUND(SUM((tk.raw_score / a.max_score) * a.weight_percent), 2) AS weighted_total,
gc.grade_letter
FROM ENROLLS e
JOIN STUDENT st ON e.student_person_id = st.person_id
JOIN PERSON p ON st.person_id = p.person_id
JOIN ASSESSMENT a ON e.course_code = a.course_code AND e.term_id = a.term_id AND e.section_no = a.section_no
JOIN TAKES tk ON tk.student_person_id = e.student_person_id AND tk.assessment_id = a.assessment_id
JOIN GRADE_CUTOFF gc ON gc.course_code = e.course_code AND gc.term_id = e.term_id AND gc.section_no = e.section_no
WHERE e.course_code = 'SE 2230' AND e.term_id = 19 AND e.section_no = 1
GROUP BY st.student_no, p.full_name, gc.grade_letter, gc.min_score, gc.max_score
HAVING weighted_total BETWEEN gc.min_score AND gc.max_score
ORDER BY weighted_total DESC;

-- Query 4: Which academic departments currently offer courses versus departments that have no courses registered yet?
SELECT d.dept_id, d.dept_name, c.course_code, c.course_name
FROM DEPARTMENT d
LEFT OUTER JOIN COURSE c ON d.dept_id = c.dept_id
ORDER BY d.dept_id, c.course_code;

-- Query 5: Which course sections in 2026-2027 Fall have assessment items defined versus sections with zero assessments configured?
SELECT s.course_code, c.course_name, s.section_no, s.classroom,
COUNT(a.assessment_id) AS assessment_count,
COALESCE(SUM(a.weight_percent), 0) AS total_weight_pct
FROM SECTION s
JOIN COURSE c ON s.course_code = c.course_code
LEFT OUTER JOIN ASSESSMENT a ON s.course_code = a.course_code AND s.term_id = a.term_id AND s.section_no = a.section_no
WHERE s.term_id = 19
GROUP BY s.course_code, c.course_name, s.section_no, s.classroom
ORDER BY assessment_count ASC, s.course_code;


-- Query 6: Which configured course sections have an invalid assessment weight sum (not equal to 100%)?
SELECT course_code, term_id, section_no,
       COUNT(*) AS item_count,
       SUM(weight_percent) AS total_weight
FROM ASSESSMENT
GROUP BY course_code, term_id, section_no
HAVING SUM(weight_percent) <> 100.00;

-- Query 7: Which students are enrolled in 3 or more course sections during the 2026-2027 Fall term, and what is their total credit load?
SELECT st.student_no, p.full_name,
COUNT(e.course_code) AS enrolled_sections,
SUM(c.credits) AS total_credits
FROM ENROLLS e
JOIN STUDENT st ON e.student_person_id = st.person_id
JOIN PERSON p ON st.person_id = p.person_id
JOIN COURSE c ON e.course_code = c.course_code
WHERE e.term_id = 19
GROUP BY st.student_no, p.full_name
HAVING COUNT(e.course_code) >= 3
ORDER BY st.student_no;

-- Query 8 (Correlated Subquery): Which students scored strictly above their own section's average on the 'Final Exam'?
SELECT st.student_no, p.full_name, a.course_code, a.section_no, tk.raw_score
FROM TAKES tk
JOIN STUDENT st ON tk.student_person_id = st.person_id
JOIN PERSON p ON st.person_id = p.person_id
JOIN ASSESSMENT a ON tk.assessment_id = a.assessment_id
WHERE a.title = 'Final Exam'
AND tk.raw_score > (
 SELECT AVG(tk2.raw_score)
FROM TAKES tk2
 WHERE tk2.assessment_id = tk.assessment_id
  )
ORDER BY a.course_code, tk.raw_score DESC;

-- Query 9 (Nested Subquery): Which students achieved the single highest raw score recorded in the 'SE 2230' Midterm Exam?
SELECT st.student_no, p.full_name, tk.raw_score
FROM TAKES tk
JOIN STUDENT st ON tk.student_person_id = st.person_id
JOIN PERSON p ON st.person_id = p.person_id
WHERE tk.assessment_id = (
SELECT assessment_id
FROM ASSESSMENT
WHERE course_code = 'SE 2230' AND term_id = 19 AND section_no = 1 AND title = 'Midterm Exam'
)
AND tk.raw_score = (
SELECT MAX(raw_score)
FROM TAKES
WHERE assessment_id = (
 SELECT assessment_id
FROM ASSESSMENT
WHERE course_code = 'SE 2230' AND term_id = 19 AND section_no = 1 AND title = 'Midterm Exam'
)
);

-- Query 10: Which active sections in 2026-2027 Fall have NO grade cutoff rules configured yet?
SELECT s.course_code, c.course_name, s.section_no, s.classroom
FROM SECTION s
JOIN COURSE c ON s.course_code = c.course_code
WHERE s.term_id = 19
AND NOT EXISTS (
SELECT 1
FROM GRADE_CUTOFF gc
WHERE gc.course_code = s.course_code
AND gc.term_id = s.term_id
AND gc.section_no = s.section_no
  )
ORDER BY s.course_code, s.section_no;

-- Query 11: What is the unified directory of all university members (both Students and Instructors) with their institutional ID and role?
SELECT st.student_no AS institutional_id, p.full_name, p.email, 'Student' AS university_role
FROM STUDENT st
JOIN PERSON p ON st.person_id = p.person_id
UNION
SELECT i.staff_no AS institutional_id, p.full_name, p.email, CONCAT('Instructor (', i.title, ')') AS university_role
FROM INSTRUCTOR i
JOIN PERSON p ON i.person_id = p.person_id
ORDER BY university_role, full_name;

-- Query 12: Using a CTE, what is the pass/fail count and average weighted score per section for sections that have grade cutoffs?
WITH StudentWeightedScores AS (
SELECT e.course_code, e.term_id, e.section_no, e.student_person_id,
ROUND(SUM((tk.raw_score / a.max_score) * a.weight_percent), 2) AS weighted_total
FROM ENROLLS e
JOIN ASSESSMENT a ON e.course_code = a.course_code AND e.term_id = a.term_id AND e.section_no = a.section_no
JOIN TAKES tk ON tk.student_person_id = e.student_person_id AND tk.assessment_id = a.assessment_id
GROUP BY e.course_code, e.term_id, e.section_no, e.student_person_id
)
SELECT sws.course_code, sws.section_no,
COUNT(*) AS total_students,
ROUND(AVG(sws.weighted_total), 2) AS section_avg_score,
SUM(CASE WHEN gc.grade_letter NOT IN ('FF', 'FAIL') THEN 1 ELSE 0 END) AS passed_count,
SUM(CASE WHEN gc.grade_letter IN ('FF', 'FAIL') THEN 1 ELSE 0 END) AS failed_count
FROM StudentWeightedScores sws
JOIN GRADE_CUTOFF gc ON gc.course_code = sws.course_code
AND gc.term_id = sws.term_id
AND gc.section_no = sws.section_no
 AND sws.weighted_total BETWEEN gc.min_score AND gc.max_score
GROUP BY sws.course_code, sws.section_no;

-- Query 13: What are the minimum, maximum, average, and standard deviation of raw scores for each assessment in SE 2230 Section 1?
SELECT a.title, a.weight_percent,
COUNT(tk.raw_score) AS graded_students,
MIN(tk.raw_score) AS min_raw,
ROUND(AVG(tk.raw_score), 2) AS avg_raw,
MAX(tk.raw_score) AS max_raw,
ROUND(STDDEV(tk.raw_score), 2) AS std_dev
FROM ASSESSMENT a
JOIN TAKES tk ON a.assessment_id = tk.assessment_id
WHERE a.course_code = 'SE 2230' AND a.term_id = 19 AND a.section_no = 1
GROUP BY a.assessment_id, a.title, a.weight_percent
ORDER BY a.assessment_id;

-- Query 14: What is the letter grade distribution (count per letter grade) in SE 2230 Section 1?
WITH SectionTotals AS (
SELECT e.student_person_id, e.course_code, e.term_id, e.section_no,
ROUND(SUM((tk.raw_score / a.max_score) * a.weight_percent), 2) AS total_score
FROM ENROLLS e
JOIN ASSESSMENT a ON e.course_code = a.course_code AND e.term_id = a.term_id AND e.section_no = a.section_no
JOIN TAKES tk ON tk.student_person_id = e.student_person_id AND tk.assessment_id = a.assessment_id
WHERE e.course_code = 'SE 2230' AND e.term_id = 19 AND e.section_no = 1
GROUP BY e.student_person_id, e.course_code, e.term_id, e.section_no
)
SELECT gc.grade_letter, COUNT(st.student_person_id) AS student_count
FROM GRADE_CUTOFF gc
LEFT JOIN SectionTotals st ON gc.course_code = st.course_code
AND gc.term_id = st.term_id
AND gc.section_no = st.section_no
AND st.total_score BETWEEN gc.min_score AND gc.max_score
WHERE gc.course_code = 'SE 2230' AND gc.term_id = 19 AND gc.section_no = 1
GROUP BY gc.grade_letter, gc.min_score
ORDER BY gc.min_score DESC;

-- Query 15: Which students have an overall weighted average above 80.00 across all their enrolled courses in 2026-2027 Fall?
SELECT st.student_no, p.full_name,
COUNT(DISTINCT e.course_code) AS courses_taken,
ROUND(AVG(sec_scores.weighted_total), 2) AS overall_term_avg
FROM STUDENT st
JOIN PERSON p ON st.person_id = p.person_id
JOIN ENROLLS e ON st.person_id = e.student_person_id
JOIN 
(SELECT tk.student_person_id, a.course_code, a.term_id, a.section_no,
SUM((tk.raw_score / a.max_score) * a.weight_percent) AS weighted_total
FROM TAKES tk
JOIN ASSESSMENT a ON tk.assessment_id = a.assessment_id
GROUP BY tk.student_person_id, a.course_code, a.term_id, a.section_no)
sec_scores ON sec_scores.student_person_id = e.student_person_id
AND sec_scores.course_code = e.course_code
AND sec_scores.term_id = e.term_id
AND sec_scores.section_no = e.section_no
WHERE e.term_id = 19
GROUP BY st.student_no, p.full_name
HAVING AVG(sec_scores.weighted_total) > 80.00
ORDER BY overall_term_avg DESC;