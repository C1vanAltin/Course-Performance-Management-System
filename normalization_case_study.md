# Normalization Case Study (Phase 2)

Project 9.7 – Course Performance Management System
SQL script: `sql/06_normalization_case_study.sql`

## 1. The flat table

We start from one spreadsheet-style grade sheet, as an instructor might keep it in Excel. Each row is one student's mark on one assessment.

**R(student_no, student_name, course_code, course_name, credits, term_name, section_no, assessment_title, max_score, weight_percent, raw_score)**

The table has 11 attributes and 24 rows: 4 students in SE 2230 (3 assessments each) and 3 students each in COMP 3315 and MATH 2255 (2 assessments each).

To keep the notation short, the attributes get letters:

| Letter | Attribute | Letter | Attribute |
|---|---|---|---|
| A | student_no | G | section_no |
| B | student_name | H | assessment_title |
| C | course_code | I | max_score |
| D | course_name | J | weight_percent |
| E | credits | K | raw_score |
| F | term_name | | |

**Problems with the flat table:**
- **Redundancy:** "Database Systems, 6 credits" is stored 12 times, and "Mert Nazcan" is stored 5 times.
- **Update anomaly:** if the weight of the SE 2230 midterm changes, 4 rows must be updated. Missing one leaves the data inconsistent.
- **Insertion anomaly:** a new course or a new assessment cannot be stored until some student has a mark for it.
- **Deletion anomaly:** deleting the last mark of a student also deletes that student's name.

## 2. Functional dependencies

| FD | Dependency | Meaning |
|---|---|---|
| FD1 | A → B | A student number identifies one student name. |
| FD2 | C → D, E | A course code determines the course name and credits. |
| FD3 | C, F, G, H → I, J | An assessment of a section (course, term, section, title) has one maximum score and one weight. |
| FD4 | A, C, F, G, H → K | A student has one mark per assessment (assumption 3: one active mark). |

The script checks that FD1–FD3 hold in the data: each GROUP BY … HAVING COUNT(DISTINCT …) > 1 query returns an empty result.

## 3. Candidate keys (attribute closure)

**Observation.** A, C, F, G and H never appear on the right-hand side of any FD. So every candidate key must contain all five of them.

**Closure of {A, C, F, G, H}:**

| Step | Rule used | Closure |
|---|---|---|
| start | – | {A, C, F, G, H} |
| 1 | FD1 (A → B) | {A, B, C, F, G, H} |
| 2 | FD2 (C → D, E) | {A, B, C, D, E, F, G, H} |
| 3 | FD3 (CFGH → I, J) | {A, B, C, D, E, F, G, H, I, J} |
| 4 | FD4 (ACFGH → K) | {A, B, C, D, E, F, G, H, I, J, K} = R |

{A, C, F, G, H}⁺ = R, so {A, C, F, G, H} is a superkey. It is also minimal, because removing any one of its attributes gives a closure that lacks that attribute. For example, {C, F, G, H}⁺ = {C, D, E, F, G, H, I, J}, which lacks A.

**Candidate key (the only one): {student_no, course_code, term_name, section_no, assessment_title}**

## 4. BCNF check on R

A relation is in BCNF if, for every non-trivial FD X → Y, X is a superkey.

| FD | Left side's closure | Superkey? | BCNF |
|---|---|---|---|
| FD1: A → B | A⁺ = {A, B} | No | **violates** |
| FD2: C → DE | C⁺ = {C, D, E} | No | **violates** |
| FD3: CFGH → IJ | CFGH⁺ = {C, D, E, F, G, H, I, J} | No | **violates** |
| FD4: ACFGH → K | ACFGH⁺ = R | Yes | OK |

R is **not** in BCNF. FD1 and FD2 are partial dependencies on the key, so R is not even in 2NF.

## 5. BCNF decomposition

At each step, R_i is split on a violating FD X → Y into (X ∪ Y) and (R_i − Y).

**Step 1 – split R on FD1 (A → B)**
- R1(A, B) = (student_no, student_name)
- R′(A, C, D, E, F, G, H, I, J, K)

**Step 2 – split R′ on FD2 (C → D, E)**
- R2(C, D, E) = (course_code, course_name, credits)
- R″(A, C, F, G, H, I, J, K)

**Step 3 – split R″ on FD3 (C, F, G, H → I, J)**
- R3(C, F, G, H, I, J) = (course_code, term_name, section_no, assessment_title, max_score, weight_percent)
- R4(A, C, F, G, H, K) = (student_no, course_code, term_name, section_no, assessment_title, raw_score)

**Result:**

| Relation | Key | FDs that hold in it | BCNF? |
|---|---|---|---|
| R1 (NF_STUDENT) | A | A → B | Yes (A is the key) |
| R2 (NF_COURSE) | C | C → DE | Yes (C is the key) |
| R3 (NF_ASSESSMENT) | CFGH | CFGH → IJ | Yes (CFGH is the key) |
| R4 (NF_SCORE) | ACFGH | ACFGH → K | Yes (ACFGH is the key) |

In every fragment, the left side of every FD is a key, so all four relations are in BCNF.

**Dependency preservation:** each of FD1–FD4 lies entirely inside one fragment (FD1 in R1, FD2 in R2, FD3 in R3, FD4 in R4). No dependency is lost, so no table needs to be left outside BCNF.

## 6. Lossless-join proof

**Theorem.** A split of R into R_a and R_b is lossless if R_a ∩ R_b → R_a or R_a ∩ R_b → R_b, that is, if the common attributes form a key of one side. We apply it to each binary split:

| Split | Common attributes | FD | Common attributes are a key of |
|---|---|---|---|
| R → R1, R′ | {A} | A → B | R1 ✔ |
| R′ → R2, R″ | {C} | C → D, E | R2 ✔ |
| R″ → R3, R4 | {C, F, G, H} | CFGH → I, J | R3 ✔ |

Every split is lossless, so the whole decomposition is lossless: R = R1 ⋈ R2 ⋈ R3 ⋈ R4.

**Check in SQL** (section 4 of the script):
- The decomposed tables are loaded from the flat table with `INSERT … SELECT DISTINCT`: 5 students, 3 courses, 7 assessments and 24 scores.
- The view `NF_REJOINED` joins the four tables back together.
- Result: the flat table has 24 rows and the join has 24 rows. There are 0 missing rows and 0 spurious rows (both directions are checked with `NOT EXISTS`). The join gives back exactly the original table.

## 7. Link to the final schema

The decomposition gives the same structure as our ER-based schema:

| Case-study table | Final schema table |
|---|---|
| NF_STUDENT | PERSON + STUDENT |
| NF_COURSE | COURSE |
| NF_ASSESSMENT | ASSESSMENT (with surrogate key assessment_id) |
| NF_SCORE | TAKES |

## 8. BCNF check of every table in the final schema

| Table | Non-trivial FDs | Left sides are keys? | BCNF |
|---|---|---|---|
| DEPARTMENT | dept_id → dept_name; dept_name → dept_id | PK; UNIQUE candidate key | Yes |
| COURSE | course_code → course_name, credits, dept_id | PK | Yes |
| TERM | term_id → all; term_name → all | PK; UNIQUE candidate key | Yes |
| PERSON | person_id → all; email → all | PK; UNIQUE candidate key | Yes |
| STUDENT | person_id → student_no; student_no → person_id | both are keys | Yes |
| INSTRUCTOR | person_id → staff_no, title; staff_no → person_id, title | both are keys | Yes |
| SECTION | (course_code, term_id, section_no) → classroom | PK | Yes |
| ASSESSMENT | assessment_id → all; (course_code, term_id, section_no, title) → all | PK; UNIQUE candidate key | Yes |
| GRADE_CUTOFF | cutoff_id → all; (course_code, term_id, section_no, grade_letter) → all | PK; UNIQUE candidate key | Yes |
| ENROLLS | none (all attributes form the key) | – | Yes |
| TEACHES | none (all attributes form the key) | – | Yes |
| TAKES | (student_person_id, assessment_id) → raw_score, graded_at | PK | Yes |

There is no FD such as classroom → … or title → … in any table, because these values can repeat. Every table in the final schema is therefore in BCNF, and no written justification for a non-BCNF table is needed.
