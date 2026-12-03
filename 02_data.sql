USE course_performance_db;

SET NAMES utf8mb4;

-- 1. DEPARTMENT (20 rows)

INSERT INTO DEPARTMENT (dept_name) VALUES
('Computer Engineering'),
('Electrical and Electronics Engineering'),
('Industrial Engineering'),
('Mechanical Engineering'),
('Civil Engineering'),
('Software Engineering'),
('Mathematics'),
('Physics'),
('Business Administration'),
('Economics'),
('Architecture'),
('Interior Architecture'),
('Psychology'),
('Sociology'),
('International Relations'),
('Medicine'),
('Mechatronics Engineering'),
('Law'),
('Graphic Design'),
('Vet');

-- 2. COURSE (20 rows)

INSERT INTO COURSE (course_code, course_name, credits, dept_id) VALUES
('SE 2230', 'Database Systems', 6, 1),
('COMP 3315', 'Computer Organization', 5, 1),
('COMP 3327', 'Computer Networks', 5, 1),
('COMP 3330', 'Automata Theory', 5, 1),
('EEE 2110', 'Digital Logic Design', 5, 2),
('EEE 2274', 'Electronics', 5, 2),
('MATH 2255', 'Linear Algebra', 5, 7),
('MATH 2201', 'Differential Equations', 5, 7),
('IE 2101', 'Operations Research', 5, 3),
('ME 2101', 'Thermodynamics', 5, 4),
('CE 2101', 'Statics and Mechanics', 5, 5),
('SENG 2102', 'Object Oriented Design', 5, 6),
('PHYS 1101', 'General Physics I', 4, 8),
('BUS 1101', 'Principles of Management', 4, 9),
('ECON 1101', 'Introduction to Economics', 4, 10),
('ARCH 1101', 'Architectural Design Studio I', 6, 11),
('PSY 1101', 'Introduction to Psychology', 4, 13),
('MED 1101', 'Human Anatomy I', 6, 16),
('LAW 1101', 'Introduction to Law', 4, 18),
('VET 1101', 'Veterinary Anatomy I', 5, 20);

-- 3. TERM (20 rows)

INSERT INTO TERM (term_name, start_date, end_date) VALUES
('2017-2018 Fall', '2017-09-18', '2018-01-19'),
('2017-2018 Spring', '2018-02-12', '2018-06-15'),
('2018-2019 Fall', '2018-09-17', '2019-01-18'),
('2018-2019 Spring', '2019-02-11', '2019-06-14'),
('2019-2020 Fall', '2019-09-16', '2020-01-17'),
('2019-2020 Spring', '2020-02-10', '2020-06-19'),
('2020-2021 Fall', '2020-09-21', '2021-01-22'),
('2020-2021 Spring', '2021-02-15', '2021-06-18'),
('2021-2022 Fall', '2021-09-20', '2022-01-21'),
('2021-2022 Spring', '2022-02-14', '2022-06-17'),
('2022-2023 Fall', '2022-09-19', '2023-01-20'),
('2022-2023 Spring', '2023-02-20', '2023-06-23'),
('2023-2024 Fall', '2023-09-25', '2024-01-26'),
('2023-2024 Spring', '2024-02-12', '2024-06-14'),
('2024-2025 Fall', '2024-09-23', '2025-01-24'),
('2024-2025 Spring', '2025-02-10', '2025-06-13'),
('2025-2026 Fall', '2025-09-22', '2026-01-23'),
('2025-2026 Spring', '2026-02-09', '2026-06-12'),
('2026-2027 Fall', '2026-09-21', '2027-01-22'),
('2026-2027 Spring', '2027-02-08', '2027-06-11');

-- 4. PERSON (50 rows: 30 students + 20 instructors)

INSERT INTO PERSON (full_name, email) VALUES
('Arda Kılıç', 'arda.kilic@stu.yasar.edu.tr'),
('Mert Nazcan', 'mert.nazcan@stu.yasar.edu.tr'),
('Civan Altın', 'civan.altin@stu.yasar.edu.tr'),
('Elif Yılmaz', 'elif.yilmaz@stu.yasar.edu.tr'),
('Burak Demir', 'burak.demir@stu.yasar.edu.tr'),
('Zeynep Kaya', 'zeynep.kaya@stu.yasar.edu.tr'),
('Emre Çelik', 'emre.celik@stu.yasar.edu.tr'),
('Selin Şahin', 'selin.sahin@stu.yasar.edu.tr'),
('Kaan Yıldız', 'kaan.yildiz@stu.yasar.edu.tr'),
('Deniz Arslan', 'deniz.arslan@stu.yasar.edu.tr'),
('Ece Aydın', 'ece.aydin@stu.yasar.edu.tr'),
('Batu Özdemir', 'batu.ozdemir@stu.yasar.edu.tr'),
('İrem Koç', 'irem.koc@stu.yasar.edu.tr'),
('Onur Kurt', 'onur.kurt@stu.yasar.edu.tr'),
('Merve Yalçın', 'merve.yalcin@stu.yasar.edu.tr'),
('Hakan Polat', 'hakan.polat@stu.yasar.edu.tr'),
('Ceren Doğan', 'ceren.dogan@stu.yasar.edu.tr'),
('Tolga Kılıç', 'tolga.kilic@stu.yasar.edu.tr'),
('Yağmur Aksoy', 'yagmur.aksoy@stu.yasar.edu.tr'),
('Tuna Korkmaz', 'tuna.korkmaz@stu.yasar.edu.tr'),
('Defne Güneş', 'defne.gunes@stu.yasar.edu.tr'),
('Yiğit Kaplan', 'yigit.kaplan@stu.yasar.edu.tr'),
('Sude Korkmaz', 'sude.korkmaz@stu.yasar.edu.tr'),
('Alperen Aslan', 'alperen.aslan@stu.yasar.edu.tr'),
('Buse Çetin', 'buse.cetin@stu.yasar.edu.tr'),
('Eren Kara', 'eren.kara@stu.yasar.edu.tr'),
('Melis Öztürk', 'melis.ozturk@stu.yasar.edu.tr'),
('Caner Şimşek', 'caner.simsek@stu.yasar.edu.tr'),
('Nazlı Yurt', 'nazli.yurt@stu.yasar.edu.tr'),
('Kerem Tunç', 'kerem.tunc@stu.yasar.edu.tr'),
-- Instructors (person_id 31..50)
('Ahmet Karahan', 'ahmet.karahan@yasar.edu.tr'),
('Ayşe Güler', 'ayse.guler@yasar.edu.tr'),
('Murat Tekin', 'murat.tekin@yasar.edu.tr'),
('Sibel Acar', 'sibel.acar@yasar.edu.tr'),
('Cemal Balcı', 'cemal.balci@yasar.edu.tr'),
('Hakan Eren', 'hakan.eren@yasar.edu.tr'),
('Deniz Soylu', 'deniz.soylu@yasar.edu.tr'),
('Leyla Tan', 'leyla.tan@yasar.edu.tr'),
('Barış Uçar', 'baris.ucar@yasar.edu.tr'),
('Esra Vural', 'esra.vural@yasar.edu.tr'),
('Tarık Öz', 'tarik.oz@yasar.edu.tr'),
('Pelin Sarı', 'pelin.sari@yasar.edu.tr'),
('Koray Dal', 'koray.dal@yasar.edu.tr'),
('Gizem Kan', 'gizem.kan@yasar.edu.tr'),
('Oğuzhan Tay', 'oguzhan.tay@yasar.edu.tr'),
('Hale Var', 'hale.var@yasar.edu.tr'),
('Volkan İşık', 'volkan.isik@yasar.edu.tr'),
('Nihan Ergün', 'nihan.ergun@yasar.edu.tr'),
('Serkan Boz', 'serkan.boz@yasar.edu.tr'),
('Aslıhan Mutlu', 'aslihan.mutlu@yasar.edu.tr');

-- 5. STUDENT (30 rows: person_id 1..30)

INSERT INTO STUDENT (person_id, student_no) VALUES
(1, '23070001052'),
(2, '24070001097'),
(3, '24070001011'),
(4, '24070001012'),
(5, '24070001013'),
(6, '24070001014'),
(7, '24070001015'),
(8, '24070001016'),
(9, '24070001017'),
(10, '24070001018'),
(11, '24070001019'),
(12, '24070001020'),
(13, '24070001021'),
(14, '24070001022'),
(15, '24070001023'),
(16, '24070001024'),
(17, '24070001025'),
(18, '24070001026'),
(19, '24070001027'),
(20, '24070001028'),
(21, '24070001029'),
(22, '24070001030'),
(23, '24070001031'),
(24, '24070001032'),
(25, '24070001033'),
(26, '24070001034'),
(27, '24070001035'),
(28, '24070001036'),
(29, '24070001037'),
(30, '24070001038');

-- 6. INSTRUCTOR (20 rows: person_id 31..50)

INSERT INTO INSTRUCTOR (person_id, staff_no, title) VALUES
(31, 'STF-1001', 'Dr. Öğr. Üyesi'),
(32, 'STF-1002', 'Prof. Dr.'),
(33, 'STF-1003', 'Dr. Öğr. Üyesi'),
(34, 'STF-1004', 'Doç. Dr.'),
(35, 'STF-1005', 'Dr. Öğr. Üyesi'),
(36, 'STF-1006', 'Prof. Dr.'),
(37, 'STF-1007', 'Dr. Öğr. Üyesi'),
(38, 'STF-1008', 'Doç. Dr.'),
(39, 'STF-1009', 'Dr. Öğr. Üyesi'),
(40, 'STF-1010', 'Dr. Öğr. Üyesi'),
(41, 'STF-1011', 'Prof. Dr.'),
(42, 'STF-1012', 'Dr. Öğr. Üyesi'),
(43, 'STF-1013', 'Doç. Dr.'),
(44, 'STF-1014', 'Dr. Öğr. Üyesi'),
(45, 'STF-1015', 'Dr. Öğr. Üyesi'),
(46, 'STF-1016', 'Prof. Dr.'),
(47, 'STF-1017', 'Dr. Öğr. Üyesi'),
(48, 'STF-1018', 'Doç. Dr.'),
(49, 'STF-1019', 'Dr. Öğr. Üyesi'),
(50, 'STF-1020', 'Dr. Öğr. Üyesi');

-- 7. SECTION (20 rows, term_id = 19: 2026-2027 Fall)

INSERT INTO SECTION (course_code, term_id, section_no, classroom) VALUES
('SE 2230', 19, 1, 'B-201'),
('SE 2230', 19, 2, 'B-202'),
('COMP 3315', 19, 1, 'B-104'),
('COMP 3327', 19, 1, 'B-105'),
('COMP 3330', 19, 1, 'B-203'),
('EEE 2110', 19, 1, 'E-101'),
('EEE 2274', 19, 1, 'E-102'),
('MATH 2255', 19, 1, 'A-301'),
('MATH 2201', 19, 1, 'A-302'),
('IE 2101', 19, 1, 'B-301'),
('ME 2101', 19, 1, 'M-101'),
('CE 2101', 19, 1, 'C-101'),
('SENG 2102', 19, 1, 'B-204'),
('PHYS 1101', 19, 1, 'F-101'),
('BUS 1101', 19, 1, 'I-101'),
('ECON 1101', 19, 1, 'I-102'),
('ARCH 1101', 19, 1, 'T-201'),
('MED 1101', 19, 1, 'T-101'),
('LAW 1101', 19, 1, 'H-101'),
('VET 1101', 19, 1, 'V-101');

-- 8. ASSESSMENT (25 rows; SE 2230 sec 1 has 5 items totaling 100%)

INSERT INTO ASSESSMENT (course_code, term_id, section_no, title, max_score, weight_percent) VALUES
('SE 2230', 19, 1, 'Quiz 1', 100.00, 10.00),
('SE 2230', 19, 1, 'Midterm Exam', 100.00, 25.00),
('SE 2230', 19, 1, 'Lab Project', 100.00, 15.00),
('SE 2230', 19, 1, 'Quiz 2', 100.00, 10.00),
('SE 2230', 19, 1, 'Final Exam', 100.00, 40.00),
('SE 2230', 19, 2, 'Midterm Exam', 100.00, 40.00),
('SE 2230', 19, 2, 'Final Exam', 100.00, 60.00),
('COMP 3315', 19, 1, 'Midterm Exam', 100.00, 40.00),
('COMP 3315', 19, 1, 'Final Exam', 100.00, 60.00),
('COMP 3327', 19, 1, 'Midterm Exam', 100.00, 40.00),
('COMP 3327', 19, 1, 'Final Exam', 100.00, 60.00),
('COMP 3330', 19, 1, 'Midterm Exam', 100.00, 40.00),
('COMP 3330', 19, 1, 'Final Exam', 100.00, 60.00),
('EEE 2110', 19, 1, 'Midterm Exam', 100.00, 40.00),
('EEE 2110', 19, 1, 'Final Exam', 100.00, 60.00),
('EEE 2274', 19, 1, 'Midterm Exam', 100.00, 40.00),
('EEE 2274', 19, 1, 'Final Exam', 100.00, 60.00),
('MATH 2255', 19, 1, 'Midterm Exam', 100.00, 40.00),
('MATH 2255', 19, 1, 'Final Exam', 100.00, 60.00),
('MED 1101', 19, 1, 'Midterm Exam', 100.00, 40.00),
('MED 1101', 19, 1, 'Final Exam', 100.00, 60.00),
('LAW 1101', 19, 1, 'Midterm Exam', 100.00, 50.00),
('LAW 1101', 19, 1, 'Final Exam', 100.00, 50.00),
('VET 1101', 19, 1, 'Midterm Exam', 100.00, 50.00),
('VET 1101', 19, 1, 'Final Exam', 100.00, 50.00);

-- 9. GRADE_CUTOFF (24 rows; non-overlapping [0, 100] intervals)

INSERT INTO GRADE_CUTOFF (course_code, term_id, section_no, grade_letter, min_score, max_score) VALUES
('SE 2230', 19, 1, 'AA', 90.00, 100.00),
('SE 2230', 19, 1, 'BA', 85.00, 89.99),
('SE 2230', 19, 1, 'BB', 80.00, 84.99),
('SE 2230', 19, 1, 'CB', 75.00, 79.99),
('SE 2230', 19, 1, 'CC', 70.00, 74.99),
('SE 2230', 19, 1, 'DC', 60.00, 69.99),
('SE 2230', 19, 1, 'DD', 50.00, 59.99),
('SE 2230', 19, 1, 'FF', 0.00, 49.99),
('SE 2230', 19, 2, 'AA', 90.00, 100.00),
('SE 2230', 19, 2, 'BA', 85.00, 89.99),
('SE 2230', 19, 2, 'BB', 80.00, 84.99),
('SE 2230', 19, 2, 'CB', 75.00, 79.99),
('SE 2230', 19, 2, 'CC', 70.00, 74.99),
('SE 2230', 19, 2, 'DC', 60.00, 69.99),
('SE 2230', 19, 2, 'DD', 50.00, 59.99),
('SE 2230', 19, 2, 'FF', 0.00, 49.99),
('MED 1101', 19, 1, 'PASS', 60.00, 100.00),
('MED 1101', 19, 1, 'FAIL', 0.00, 59.99),
('LAW 1101', 19, 1, 'PASS', 50.00, 100.00),
('LAW 1101', 19, 1, 'FAIL', 0.00, 49.99),
('VET 1101', 19, 1, 'PASS', 55.00, 100.00),
('VET 1101', 19, 1, 'FAIL', 0.00, 54.99),
('MATH 2255', 19, 1, 'PASS', 50.00, 100.00),
('MATH 2255', 19, 1, 'FAIL', 0.00, 49.99);

-- 10. ENROLLS (80 rows; students 1..30 in SE 2230 sec 1 + 50 rows in 5 other sections)

INSERT INTO ENROLLS (student_person_id, course_code, term_id, section_no)
SELECT person_id, 'SE 2230', 19, 1
FROM STUDENT
UNION ALL
SELECT person_id,
       CASE
           WHEN person_id <= 10 THEN 'COMP 3315'
           WHEN person_id <= 20 THEN 'COMP 3327'
           ELSE 'COMP 3330'
       END,
       19, 1
FROM STUDENT
UNION ALL
SELECT person_id,
       CASE
           WHEN person_id <= 10 THEN 'MATH 2255'
           ELSE 'EEE 2110'
       END,
       19, 1
FROM STUDENT
WHERE person_id <= 20;

-- 11. TEACHES (20 rows; instructors 31..50 assigned to the 20 sections)

INSERT INTO TEACHES (instructor_person_id, course_code, term_id, section_no) VALUES
(31, 'SE 2230', 19, 1),
(32, 'SE 2230', 19, 2),
(33, 'COMP 3315', 19, 1),
(34, 'COMP 3327', 19, 1),
(35, 'COMP 3330', 19, 1),
(36, 'EEE 2110', 19, 1),
(37, 'EEE 2274', 19, 1),
(38, 'MATH 2255', 19, 1),
(39, 'MATH 2201', 19, 1),
(40, 'IE 2101', 19, 1),
(41, 'ME 2101', 19, 1),
(42, 'CE 2101', 19, 1),
(43, 'SENG 2102', 19, 1),
(44, 'PHYS 1101', 19, 1),
(45, 'BUS 1101', 19, 1),
(46, 'ECON 1101', 19, 1),
(47, 'ARCH 1101', 19, 1),
(48, 'MED 1101', 19, 1),
(49, 'LAW 1101', 19, 1),
(50, 'VET 1101', 19, 1);

-- 12. TAKES (250 rows via Recursive CTE; every enrolled student x every assessment
--     of the section: 30 x 5 in SE 2230 sec 1 = 150 rows + 50 x 2 = 100 rows)

INSERT INTO TAKES (student_person_id, assessment_id, raw_score, graded_at)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 250
),
generated_pairs AS (
    SELECT
        e.student_person_id,
        a.assessment_id,
        a.max_score,
        ROW_NUMBER() OVER (ORDER BY a.assessment_id, e.student_person_id) AS n
    FROM ENROLLS e
    JOIN ASSESSMENT a ON a.course_code = e.course_code
                     AND a.term_id = e.term_id
                     AND a.section_no = e.section_no
)
SELECT
    gp.student_person_id,
    gp.assessment_id,
    LEAST(ROUND(45 + ((s.n * 17) % 56) + ((s.n * 7) % 100) / 100, 2), gp.max_score) AS raw_score,
    TIMESTAMPADD(HOUR, -s.n, '2026-12-01 12:00:00') AS graded_at
FROM seq s
JOIN generated_pairs gp ON gp.n = s.n;
