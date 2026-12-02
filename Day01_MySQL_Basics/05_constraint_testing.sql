/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : Constraint Testing
Purpose : Inserts sample data and tests each constraint.
          Errors below are EXPECTED - they prove the
          constraints are preventing invalid data.
Author  : Alan Varghese
Date    : 02-12-2026
--------------------------------------------------
*/

USE college_db;

-- Step A: Insert two departments
INSERT INTO department (department_name, building)
VALUES ('Computer Applications', 'Block A'),
       ('Commerce', 'Block B');

SELECT * FROM department;

-- Step B: Insert a valid student
INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);

-- student_id generated automatically, status = Active
SELECT * FROM student;

-- Experiment 1: Duplicate PRIMARY KEY
-- Result: Error Code 1062 Duplicate entry '1' for key 'student.PRIMARY'
INSERT INTO student (student_id, student_name, email, age, admission_date, department_id)
VALUES (1, 'Ravi', 'ravi@gmail.com', 20, '2026-06-01', 1);

-- Experiment 2: NULL in NOT NULL column (student_name missing)
-- Result: Error Code 1364 Field 'student_name' doesn't have a default value
INSERT INTO student (email, age, admission_date, department_id)
VALUES ('noname@gmail.com', 20, '2026-06-01', 1);

-- Experiment 3: Duplicate email (UNIQUE)
-- Result: Error Code 1062 Duplicate entry 'arun@gmail.com' for key 'student.email'
INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Arun K', 'arun@gmail.com', 22, '2026-06-01', 1);

-- Experiment 4: CHECK constraint violation (age 15)
-- Result: Error Code 3819 Check constraint 'student_chk_1' is violated
INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Minor', 'minor@gmail.com', 15, '2026-06-01', 1);

-- Experiment 5: FOREIGN KEY violation (department 99 does not exist)
-- Result: Error Code 1452 Cannot add or update a child row: a foreign key constraint fails
INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Meera', 'meera@gmail.com', 20, '2026-06-01', 99);

-- Experiment 6: DEFAULT value (status not given)
-- Result: Success - status automatically set to 'Active'
INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Anu', 'anu@gmail.com', 19, '2026-06-01', 2);

SELECT * FROM student;