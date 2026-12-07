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


INSERT INTO department (department_name, building)
VALUES ('Computer Applications', 'Block A'),
       ('Commerce', 'Block B');

SELECT * FROM department;

INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);


SELECT * FROM student;


INSERT INTO student (student_id, student_name, email, age, admission_date, department_id)
VALUES (1, 'Ravi', 'ravi@gmail.com', 20, '2026-06-01', 1);


INSERT INTO student (email, age, admission_date, department_id)
VALUES ('noname@gmail.com', 20, '2026-06-01', 1);


INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Arun K', 'arun@gmail.com', 22, '2026-06-01', 1);


INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Minor', 'minor@gmail.com', 15, '2026-06-01', 1);


INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Meera', 'meera@gmail.com', 20, '2026-06-01', 99);


INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Anu', 'anu@gmail.com', 19, '2026-06-01', 2);

SELECT * FROM student;
