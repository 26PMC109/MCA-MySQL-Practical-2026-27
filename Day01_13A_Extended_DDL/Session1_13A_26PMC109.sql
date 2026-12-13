/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - 13A Extended DDL Assignment
Topics  : CREATE INDEX / DROP INDEX, ALTER TABLE,
          TRUNCATE TABLE, DROP TABLE
Author  : Alan Varghese
Reg No  : 26PMC109
Date    : 13-12-2026
--------------------------------------------------
Runs on the college_db and library_db built in Day01_MySQL_Basics
and changed in Day01_followup (building dropped from department,
phone_number added to student).

Errors in Q2, Q9 and Q15 are EXPECTED - they prove the
constraints are working. Run this file once, question by question
(Ctrl+Enter). Running it a second time gives "Duplicate key name"
and "Duplicate column name" errors because the indexes and columns
already exist.
--------------------------------------------------
*/

USE college_db;

SELECT VERSION();
SHOW TABLES;


/* ==================================================
   Part A - CREATE INDEX
   ================================================== */

/* Q1: Create an index named idx_student_name on the student_name column
   of the student table. Then run SHOW INDEX FROM student; and identify
   the Key_name, Column_name and Non_unique columns. */

CREATE INDEX idx_student_name
ON student(student_name);

SHOW INDEX FROM student;

/* Answer:
   - Key_name    = idx_student_name (name of the index)
   - Column_name = student_name     (column the index is built on)
   - Non_unique  = 1                (duplicates allowed)
   PRIMARY and email show Non_unique = 0 because they are unique.
*/


/* Q2: Create a unique index named idx_course_code on the course_code
   column of the course table. What error do you get when duplicate
   values exist? */

CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM course;

-- Test: insert a second course with an existing code (CS101)
-- Expected: Error Code 1062. Duplicate entry 'CS101' for key 'course.course_code'
INSERT INTO course (course_name, course_code, duration_months, course_fee)
VALUES ('MSc Computer Science', 'CS101', 6, 60000.00);

/* Answer:
   - course_code is already UNIQUE, so the duplicate INSERT fails with 1062.
   - A normal (non-unique) index never fails because of duplicates.
   - If duplicates were already in the column, CREATE UNIQUE INDEX itself
     would fail with Error 1062 (Duplicate entry ... for key ...). The
     duplicates must be removed before the unique index can be created.
*/


/* Q3: Create a composite index named idx_dept_status on
   (department_id, status) in the student table. */

CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;

-- Query that can use the composite index
SELECT * FROM student
WHERE department_id = 1
AND status = 'Active';

/* Answer:
   The index stores department_id and status together in sorted order, so
   MySQL can jump straight to the matching rows for both conditions
   instead of scanning the whole student table.
*/


/* Q4: Drop the index idx_student_name and verify it is gone. */

DROP INDEX idx_student_name
ON student;

SHOW INDEX FROM student;   -- idx_student_name is no longer listed


/* Q5: Difference between a PRIMARY KEY and a UNIQUE index.

   Answer:
   - PRIMARY KEY: only ONE per table. NULL is not allowed. It identifies
     each row (in InnoDB the rows are stored in primary key order).
   - UNIQUE index: MANY can exist in one table. NULL is allowed, and
     several rows can hold NULL. It only blocks duplicate non-NULL values.
*/


/* ==================================================
   Part B - ALTER TABLE
   ================================================== */

/* Q6: Add a new column phone VARCHAR(15) to the student table. */

ALTER TABLE student
ADD COLUMN phone VARCHAR(15);

DESCRIBE student;   -- phone is added as the last column


/* Q7: Change phone to VARCHAR(20) and place it immediately after email. */

ALTER TABLE student
MODIFY COLUMN phone VARCHAR(20) AFTER email;

DESCRIBE student;   -- phone now comes right after email


/* Q8: Rename the column phone to mobile_number. */

ALTER TABLE student
RENAME COLUMN phone TO mobile_number;

-- Fallback for MySQL 5.7:
-- ALTER TABLE student CHANGE COLUMN phone mobile_number VARCHAR(20);

DESCRIBE student;


/* Q9: Add a CHECK constraint (after creation) so that age <= 60.
   Then test it with a student aged 65. */

ALTER TABLE student
ADD CONSTRAINT chk_age_max CHECK (age <= 60);

-- Expected: Error Code 3819. Check constraint 'chk_age_max' is violated.
INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Joseph Mathew', 'joseph@gmail.com', 65, '2026-06-01', 1);

SHOW CREATE TABLE student;   -- chk_age_max appears in the definition


/* Q10: Add a DEFAULT value to the building column of department, then
   insert a department without specifying building.

   Note: building was dropped in the Day 01 Follow-up (Exercise 7),
   so it is added back first (without a default). */

ALTER TABLE department
ADD COLUMN building VARCHAR(50);

ALTER TABLE department
ALTER COLUMN building SET DEFAULT 'Main Block';

INSERT INTO department (department_name)
VALUES ('Mathematics');

SELECT * FROM department;

/* Result:
   Mathematics gets building = 'Main Block' from the default.
   Older rows show NULL, because a DEFAULT only applies to new rows.
*/


/* Q11: Drop the mobile_number column from the student table. */

ALTER TABLE student
DROP COLUMN mobile_number;

DESCRIBE student;   -- mobile_number is gone


/* Q12: Rename the table course to course_master, then rename it back. */

ALTER TABLE course
RENAME TO course_master;

SHOW TABLES;   -- course_master is listed, course is not

ALTER TABLE course_master
RENAME TO course;

SHOW TABLES;   -- course is back


/* ==================================================
   Part C - TRUNCATE TABLE
   ================================================== */

/* Q13: Create a copy of department, insert at least three rows,
   TRUNCATE it and check the row count. */

CREATE TABLE department_copy AS
SELECT * FROM department;

-- The copy has no AUTO_INCREMENT, so department_id is given
INSERT INTO department_copy (department_id, department_name, building)
VALUES
(10, 'Physics',   'Block C'),
(11, 'Chemistry', 'Block C'),
(12, 'English',   'Block D');

SELECT * FROM department_copy;

TRUNCATE TABLE department_copy;

SELECT COUNT(*) FROM department_copy;   -- 0


/* Q14: Two differences between TRUNCATE TABLE and DELETE FROM.

   Answer:
   1. WHERE clause: DELETE FROM t WHERE ... can remove selected rows.
      TRUNCATE has no WHERE clause and always removes ALL rows.
   2. Speed: TRUNCATE is faster on large tables because it drops and
      recreates the table instead of deleting row by row.
   3. AUTO_INCREMENT: TRUNCATE resets the counter to 1. DELETE keeps it.
   4. Rollback: TRUNCATE is DDL and commits automatically, so it cannot
      be rolled back. DELETE is DML and can be rolled back in a transaction.
*/


/* Q15: TRUNCATE a table referenced by a FOREIGN KEY. */

-- Expected: Error Code 1701. Cannot truncate a table referenced in a
-- foreign key constraint (`college_db`.`student`, CONSTRAINT `student_ibfk_1` ...)
TRUNCATE TABLE department;

/* Answer:
   student.department_id references department, so MySQL refuses to
   TRUNCATE department, even if no student points at some of its rows.
   Safe workaround:
   1. Remove the child rows first:   DELETE FROM student;
   2. Then clear the parent:         DELETE FROM department;
   (or drop the FOREIGN KEY, TRUNCATE, and add the FOREIGN KEY again).
   SET FOREIGN_KEY_CHECKS = 0 should be avoided on real data because
   it can leave students pointing to departments that do not exist.
   Not executed here, so the data is kept.
*/


/* ==================================================
   Part D - DROP TABLE
   ================================================== */

/* Q16: Create temp_test, insert one row, drop it and verify. */

CREATE TABLE temp_test
(
    id   INT PRIMARY KEY,
    note VARCHAR(50)
);

INSERT INTO temp_test (id, note)
VALUES (1, 'test row');

SELECT * FROM temp_test;

DROP TABLE temp_test;

SHOW TABLES;   -- temp_test is no longer listed


/* Q17: Drop department_copy only if it exists. */

DROP TABLE IF EXISTS department_copy;

/* Answer:
   Without IF EXISTS, running the script a second time gives
   Error 1051 (Unknown table) and the script stops. With IF EXISTS
   MySQL only gives a warning, so the script can be re-run safely.
*/


/* Q18: Why does DROP TABLE department; fail while student rows refer
   to it? (Not executed - steps only.)

   Answer:
   The FOREIGN KEY on student.department_id depends on the department
   table. MySQL 8 refuses with Error 3730: Cannot drop table 'department'
   referenced by a foreign key constraint 'student_ibfk_1' on table 'student'.
   Steps first:
   1. Drop the child table (DROP TABLE student;), or remove the link:
      ALTER TABLE student DROP FOREIGN KEY student_ibfk_1;
      (exact name from SHOW CREATE TABLE student;)
   2. Then DROP TABLE department; will succeed.
*/


/* ==================================================
   Part E - Integrated Challenge
   ================================================== */

/* Q19: Using library_db:
   1. List all tables
   2. Show the structure of book and member
   3. Create index idx_book_title on book(title)
   4. Add column publisher VARCHAR(80) to book
   5. Rename publisher to publisher_name
   6. Show the final structure of book */

USE library_db;

SHOW TABLES;                                   -- 1

DESCRIBE book;                                 -- 2
DESCRIBE member;

CREATE INDEX idx_book_title
ON book(title);                                -- 3

ALTER TABLE book
ADD COLUMN publisher VARCHAR(80);              -- 4

ALTER TABLE book
RENAME COLUMN publisher TO publisher_name;     -- 5

DESCRIBE book;                                 -- 6
SHOW INDEX FROM book;


/* Q20: Reset the book table for a fresh test run without dropping it:
   remove all rows, reset AUTO_INCREMENT to 1, confirm count is zero. */

-- Sample rows so there is something to reset
INSERT INTO book (title, isbn, price, publication_year, publisher_name)
VALUES
('Learning SQL', '9781492057611', 799.00, 2020, 'OReilly'),
('Database System Concepts', '9789390727506', 950.00, 2019, 'McGraw Hill');

SELECT * FROM book;

TRUNCATE TABLE book;           -- removes all rows and resets AUTO_INCREMENT

SELECT COUNT(*) FROM book;     -- 0

-- Proof that the counter was reset: the next book gets book_id = 1
INSERT INTO book (title, isbn, price, publication_year)
VALUES ('Test Book', 'TEST-001', 100.00, 2025);

SELECT book_id, title FROM book;

TRUNCATE TABLE book;
SELECT COUNT(*) FROM book;     -- 0 again

/* Answer:
   DELETE FROM book; removes the rows but keeps the old counter (the next
   book would get id 4), so an extra ALTER TABLE book AUTO_INCREMENT = 1;
   is needed. TRUNCATE does both in one faster statement. It is allowed
   here because no other table has a FOREIGN KEY pointing to book.
*/


/* Q21: Why is ALTER TABLE better than DROP TABLE + recreate in production?

   Answer:
   1. DROP TABLE deletes all the data. ALTER TABLE keeps the existing rows.
   2. DROP TABLE also removes indexes, constraints, triggers and
      privileges, and breaks FOREIGN KEYs from other tables. While the
      table is being recreated the application cannot use it.
   Acceptable case: an empty table or a test/practice table (like this
   lab), or a table whose data can be fully reloaded from a script or
   backup during planned maintenance.
*/
