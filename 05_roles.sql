USE course_performance_db;
-- 05_roles.sql : users, roles and GRANT statements (least privilege)

DROP USER IF EXISTS 'instructor_user'@'localhost';
DROP USER IF EXISTS 'viewer_user'@'localhost';
DROP ROLE IF EXISTS 'role_instructor';
DROP ROLE IF EXISTS 'role_viewer';


-- ROLE 1: role_instructor
-- Who: instructors 
-- Needs: configure assessments and grade cutoffs, record/update marks and read everything that is needed to compute and show performance summaries.
-- Does NOT get: DDL, DELETE on TAKES (a mark is replaced, never deleted) any write access to people/courses/sections/enrolments, or access to SCORE_AUDIT_LOG

CREATE ROLE 'role_instructor';
GRANT SELECT ON course_performance_db.DEPARTMENT   TO 'role_instructor';
GRANT SELECT ON course_performance_db.COURSE       TO 'role_instructor';
GRANT SELECT ON course_performance_db.TERM         TO 'role_instructor';
GRANT SELECT ON course_performance_db.SECTION      TO 'role_instructor';
GRANT SELECT ON course_performance_db.PERSON       TO 'role_instructor';
GRANT SELECT ON course_performance_db.STUDENT      TO 'role_instructor';
GRANT SELECT ON course_performance_db.INSTRUCTOR   TO 'role_instructor';
GRANT SELECT ON course_performance_db.ENROLLS      TO 'role_instructor';
GRANT SELECT ON course_performance_db.TEACHES      TO 'role_instructor';

-- Use case 1: configure section assessments
GRANT SELECT, INSERT, UPDATE, DELETE ON course_performance_db.ASSESSMENT   TO 'role_instructor';
-- Use case 3: configure grade cutoffs
GRANT SELECT, INSERT, UPDATE, DELETE ON course_performance_db.GRADE_CUTOFF TO 'role_instructor';
-- Use case 2: record and update marks (validated by the triggers)
GRANT SELECT, INSERT, UPDATE ON course_performance_db.TAKES TO 'role_instructor';

-- Use cases 4-6: views, function and procedure
GRANT SELECT ON course_performance_db.vw_public_section_performance TO 'role_instructor';
GRANT SELECT ON course_performance_db.vw_student_final_grades       TO 'role_instructor';
GRANT SELECT ON course_performance_db.vw_assessment_score_details   TO 'role_instructor';
GRANT EXECUTE ON FUNCTION  course_performance_db.fn_calculate_weighted_total TO 'role_instructor';
GRANT EXECUTE ON PROCEDURE course_performance_db.sp_upsert_student_score     TO 'role_instructor';


-- ROLE 2: role_viewer
-- Who: read-only public reporting (student portal / department staff).
-- Gets ONLY the course catalogue and the view that hides sensitive columns
-- (no e-mails, no student_no/staff_no, no individual raw scores).
-- No access to any base table with personal data or marks, no writes, no EXECUTE.

CREATE ROLE 'role_viewer';

GRANT SELECT ON course_performance_db.DEPARTMENT TO 'role_viewer';
GRANT SELECT ON course_performance_db.COURSE     TO 'role_viewer';
GRANT SELECT ON course_performance_db.TERM       TO 'role_viewer';
GRANT SELECT ON course_performance_db.SECTION    TO 'role_viewer';
GRANT SELECT ON course_performance_db.vw_public_section_performance TO 'role_viewer';


CREATE USER 'instructor_user'@'localhost' IDENTIFIED BY 'Instructor#2026';
CREATE USER 'viewer_user'@'localhost'     IDENTIFIED BY 'Viewer#2026';

GRANT 'role_instructor' TO 'instructor_user'@'localhost';
GRANT 'role_viewer'     TO 'viewer_user'@'localhost';

SET DEFAULT ROLE 'role_instructor' TO 'instructor_user'@'localhost';
SET DEFAULT ROLE 'role_viewer'     TO 'viewer_user'@'localhost';

SHOW GRANTS FOR 'instructor_user'@'localhost' USING 'role_instructor';
SHOW GRANTS FOR 'viewer_user'@'localhost' USING 'role_viewer';

