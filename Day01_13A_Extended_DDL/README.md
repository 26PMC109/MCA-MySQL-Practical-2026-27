# Day 01 - 13A Extended DDL Assignment

**Student:** Alan Varghese | **Register Number:** 26PMC109 | **Date:** 13-12-2026

**Script:** [Session1_13A_26PMC109.sql](Session1_13A_26PMC109.sql)

**MySQL Server version:** 8.0.46 (screenshots taken in MySQL Workbench 8.0 CE)

## Topics covered

- CREATE INDEX, CREATE UNIQUE INDEX, composite index, DROP INDEX, SHOW INDEX
- ALTER TABLE: ADD / MODIFY / RENAME / DROP COLUMN, ADD CONSTRAINT CHECK, SET DEFAULT, RENAME TO
- TRUNCATE TABLE and how it differs from DELETE
- DROP TABLE, DROP TABLE IF EXISTS and FOREIGN KEY restrictions

The script runs on college_db and library_db as they were left after
Day01_MySQL_Basics and Day01_followup. Because the Follow-up (Exercise 7) dropped
`building` from department, Q10 adds the column back before setting its default.

---

## Part A: CREATE INDEX (Q1-Q5)

| Q | Statement | Result |
|---|-----------|--------|
| Q1 | `CREATE INDEX idx_student_name ON student(student_name);` | SHOW INDEX: Key_name = idx_student_name, Column_name = student_name, Non_unique = 1 |
| Q2 | `CREATE UNIQUE INDEX idx_course_code ON course(course_code);` | Index created. Inserting a second `CS101` gives **Error 1062** Duplicate entry 'CS101' |
| Q3 | `CREATE INDEX idx_dept_status ON student(department_id, status);` | Composite index on two columns |
| Q4 | `DROP INDEX idx_student_name ON student;` | No longer listed in SHOW INDEX |
| Q5 | Written answer | PRIMARY KEY: one per table, no NULL. UNIQUE index: many per table, NULLs allowed |

![Q1 - SHOW INDEX FROM student](screenshots/01_show_index_student.png)

**Q3:** a composite index keeps department_id and status sorted together, so
`WHERE department_id = 1 AND status = 'Active'` can find the rows without scanning the whole table.

![Q2 - Error 1062 on duplicate course code](screenshots/02_unique_index_error.png)

![Q3 - composite index idx_dept_status](screenshots/03_composite_index.png)

## Part B: ALTER TABLE (Q6-Q12)

| Q | Statement | Result |
|---|-----------|--------|
| Q6 | `ALTER TABLE student ADD COLUMN phone VARCHAR(15);` | phone added at the end |
| Q7 | `ALTER TABLE student MODIFY COLUMN phone VARCHAR(20) AFTER email;` | phone is varchar(20), right after email |
| Q8 | `ALTER TABLE student RENAME COLUMN phone TO mobile_number;` | Column renamed |
| Q9 | `ALTER TABLE student ADD CONSTRAINT chk_age_max CHECK (age <= 60);` | Student aged 65 gives **Error 3819** Check constraint 'chk_age_max' is violated |
| Q10 | `ALTER TABLE department ALTER COLUMN building SET DEFAULT 'Main Block';` | New department Mathematics gets building = Main Block |
| Q11 | `ALTER TABLE student DROP COLUMN mobile_number;` | Column removed |
| Q12 | `ALTER TABLE course RENAME TO course_master;` and back | SHOW TABLES shows course_master, then course again |

![Q7 - phone placed after email](screenshots/04_describe_after_alter.png)

![Q9 - Error 3819 CHECK constraint violated](screenshots/05_check_error.png)

![Q10 - Mathematics gets default building](screenshots/06_default_building.png)

![Q12 - course renamed to course_master](screenshots/07_rename_table.png)

## Part C: TRUNCATE TABLE (Q13-Q15)

| Q | Statement | Result |
|---|-----------|--------|
| Q13 | `CREATE TABLE department_copy AS SELECT * FROM department;` + 3 rows + `TRUNCATE` | `SELECT COUNT(*)` = 0 |
| Q15 | `TRUNCATE TABLE department;` | **Error 1701** Cannot truncate a table referenced in a foreign key constraint |

![Q13 - COUNT is 0 after TRUNCATE](screenshots/08_truncate_count.png)

![Q15 - Error 1701](screenshots/09_truncate_fk_error.png)

**Q14: TRUNCATE vs DELETE**

| | TRUNCATE | DELETE |
|---|----------|--------|
| WHERE clause | Not allowed, removes all rows | Allowed |
| Speed | Faster (recreates the table) | Row by row |
| AUTO_INCREMENT | Reset to 1 | Kept |
| Rollback | No (DDL, auto-commit) | Yes, inside a transaction |

**Q15 workaround:** delete the child rows (student) first, then the parent rows, or drop
the FOREIGN KEY, truncate, and add it back. Turning off FOREIGN_KEY_CHECKS can leave orphan rows.

## Part D: DROP TABLE (Q16-Q18)

- **Q16:** temp_test created, 1 row inserted, dropped. SHOW TABLES no longer lists it.
- **Q17:** `DROP TABLE IF EXISTS department_copy;`. IF EXISTS stops Error 1051 when the
  script is run again.
- **Q18 (not executed):** `DROP TABLE department;` fails with **Error 3730** because
  student_ibfk_1 references it. Drop the student table or its FOREIGN KEY first.

## Part E: Integrated Challenge (Q19-Q21)

- **Q19:** In library_db: SHOW TABLES, DESCRIBE book/member, index idx_book_title,
  add publisher, rename it to publisher_name. The final book table has 6 columns.
- **Q20:** `TRUNCATE TABLE book;` removed all rows. The next book inserted received
  book_id = 1, which proves AUTO_INCREMENT was reset. DELETE would have kept the counter.

![Q19 - final structure of book](screenshots/10_describe_book.png)

![Q20 - book_id restarts at 1 after TRUNCATE](screenshots/11_book_reset.png)

- **Q21:** ALTER TABLE keeps the data, indexes, constraints and links to other tables.
  DROP + recreate loses them. Drop and recreate is only acceptable for empty or test tables.

---

## Errors observed (expected)

| Error code | Question | Meaning |
|------------|----------|---------|
| 1062 | Q2 | Duplicate value in a UNIQUE column |
| 1831 (warning) | Q2 | Duplicate index: course_code already had a UNIQUE index, so idx_course_code is a second copy |
| 3819 | Q9 | CHECK constraint violated |
| 1701 | Q15 | Cannot TRUNCATE a table referenced by a FOREIGN KEY |
| 3730 | Q18 | Cannot DROP a table referenced by a FOREIGN KEY |

## What I learned

- Indexes speed up searching, and a UNIQUE index also prevents duplicates.
- ALTER TABLE changes structure without losing data. MODIFY replaces the whole column definition.
- TRUNCATE is fast and resets AUTO_INCREMENT, but it cannot be used on a parent table of a FOREIGN KEY.
- IF EXISTS makes scripts safe to run more than once.
