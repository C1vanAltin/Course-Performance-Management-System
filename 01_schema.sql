DROP DATABASE IF EXISTS course_performance_db;
CREATE DATABASE course_performance_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE course_performance_db;

CREATE TABLE DEPARTMENT (
    dept_id INT AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    PRIMARY KEY (dept_id)
);

CREATE TABLE COURSE (
    course_code VARCHAR(15) NOT NULL PRIMARY KEY,
    course_name VARCHAR(120) NOT NULL,
    credits TINYINT UNSIGNED NOT NULL,
    dept_id INT NOT NULL,

    CONSTRAINT fk_course_dept FOREIGN KEY (dept_id) 
        REFERENCES DEPARTMENT(dept_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_course_credits CHECK (credits > 0)
);

CREATE TABLE TERM (
    term_id INT AUTO_INCREMENT PRIMARY key,
    term_name VARCHAR(50) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    
    CONSTRAINT chk_term_dates CHECK (end_date > start_date)
);

CREATE TABLE PERSON (
    person_id INT AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    PRIMARY KEY (person_id)
);

CREATE TABLE STUDENT (
    person_id INT NOT NULL,
    student_no VARCHAR(20) NOT NULL UNIQUE,
    PRIMARY KEY (person_id),
    
    CONSTRAINT fk_student_person FOREIGN KEY (person_id) 
        REFERENCES PERSON(person_id) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE INSTRUCTOR (
    person_id INT NOT NULL,
    staff_no VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(50) NOT NULL,
    PRIMARY KEY (person_id),
    
    CONSTRAINT fk_instructor_person FOREIGN KEY (person_id) 
        REFERENCES PERSON(person_id) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE SECTION (
    course_code VARCHAR(15) NOT NULL,
    term_id INT NOT NULL,
    section_no INT UNSIGNED NOT NULL,
    classroom VARCHAR(30) NOT NULL,
    PRIMARY KEY (course_code, term_id, section_no),
    CONSTRAINT fk_section_course FOREIGN KEY (course_code) 
        REFERENCES COURSE(course_code) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_section_term FOREIGN KEY (term_id) 
        REFERENCES TERM(term_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_section_no CHECK (section_no > 0)
);

CREATE TABLE ASSESSMENT (
    assessment_id INT AUTO_INCREMENT PRIMARY key,
    course_code VARCHAR(15) NOT NULL,
    term_id INT NOT NULL,
    section_no INT UNSIGNED NOT NULL,
    title VARCHAR(80) NOT NULL,
    max_score DECIMAL(6, 2) NOT NULL,
    weight_percent DECIMAL(5, 2) NOT NULL,
    UNIQUE (course_code, term_id, section_no, title),
    CONSTRAINT fk_assessment_section FOREIGN KEY (course_code, term_id, section_no) 
        REFERENCES SECTION(course_code, term_id, section_no) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT chk_assessment_max_score CHECK (max_score > 0),
    CONSTRAINT chk_assessment_weight CHECK (weight_percent > 0 AND weight_percent <= 100)
);

CREATE TABLE GRADE_CUTOFF (
    cutoff_id INT AUTO_INCREMENT PRIMARY key,
    course_code VARCHAR(15) NOT NULL ,
    term_id INT NOT NULL ,
    section_no INT UNSIGNED NOT NULL ,
    grade_letter VARCHAR(5) NOT NULL ,
    min_score DECIMAL(5, 2) NOT NULL,
    max_score DECIMAL(5, 2) NOT NULL,
    UNIQUE (course_code, term_id, section_no, grade_letter),
    CONSTRAINT fk_cutoff_section FOREIGN KEY (course_code, term_id, section_no) 
        REFERENCES SECTION(course_code, term_id, section_no) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT chk_cutoff_range CHECK (min_score >= 0 AND max_score <= 100 AND min_score <= max_score)
);

CREATE TABLE ENROLLS (
    student_person_id INT NOT NULL,
    course_code VARCHAR(15) NOT NULL,
    term_id INT NOT NULL,
    section_no INT UNSIGNED NOT NULL,
    PRIMARY KEY (student_person_id, course_code, term_id, section_no),
    CONSTRAINT fk_enrolls_student FOREIGN KEY (student_person_id) 
        REFERENCES STUDENT(person_id) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_enrolls_section FOREIGN KEY (course_code, term_id, section_no) 
        REFERENCES SECTION(course_code, term_id, section_no) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE TEACHES (
    instructor_person_id INT NOT NULL,
    course_code VARCHAR(15) NOT NULL,
    term_id INT NOT NULL,
    section_no INT UNSIGNED NOT NULL,
    PRIMARY KEY (instructor_person_id, course_code, term_id, section_no),
    CONSTRAINT fk_teaches_instructor FOREIGN KEY (instructor_person_id) 
        REFERENCES INSTRUCTOR(person_id) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_teaches_section FOREIGN KEY (course_code, term_id, section_no) 
        REFERENCES SECTION(course_code, term_id, section_no) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE TAKES (
    student_person_id INT NOT NULL,
    assessment_id INT NOT NULL,
    raw_score DECIMAL(6, 2) NOT NULL,
    graded_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (student_person_id, assessment_id),
    CONSTRAINT fk_takes_student FOREIGN KEY (student_person_id) 
        REFERENCES STUDENT(person_id) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_takes_assessment FOREIGN KEY (assessment_id) 
        REFERENCES ASSESSMENT(assessment_id) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT chk_takes_raw_score CHECK (raw_score >= 0)
);
