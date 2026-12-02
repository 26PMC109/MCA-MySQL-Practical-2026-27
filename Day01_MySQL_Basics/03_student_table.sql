/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : Student Table Creation
Purpose : Creates a Student table to store student details.
Constraints used:
  1. PRIMARY KEY
  2. AUTO_INCREMENT
  3. NOT NULL
  4. UNIQUE
  5. CHECK
  6. DEFAULT
  7. FOREIGN KEY
Author  : Alan Varghese
Date    : 02-12-2026
--------------------------------------------------
*/

USE college_db;

CREATE TABLE student
(
    student_id     INT PRIMARY KEY AUTO_INCREMENT,    -- unique ID, auto generated
    student_name   VARCHAR(60) NOT NULL,              -- name is required
    email          VARCHAR(100) UNIQUE NOT NULL,      -- no two students share an email
    age            INT CHECK (age >= 18),             -- rejects age below 18
    admission_date DATE NOT NULL,                     -- must be recorded
    status         VARCHAR(20) DEFAULT 'Active',      -- default value
    department_id  INT NOT NULL,                      -- must belong to a department
    FOREIGN KEY (department_id)
        REFERENCES department(department_id)          -- must be an existing department
);

-- Display the table structure
DESCRIBE student;

-- Now 2 tables should be listed
SHOW TABLES;