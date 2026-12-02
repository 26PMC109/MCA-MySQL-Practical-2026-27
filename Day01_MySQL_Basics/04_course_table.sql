/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : Course Table Creation
Purpose : Creates a Course table to store course details.
Constraints used:
  1. PRIMARY KEY
  2. AUTO_INCREMENT
  3. NOT NULL
  4. UNIQUE
  5. CHECK
  6. DEFAULT
Author  : Alan Varghese
Date    : 02-12-2026
--------------------------------------------------
*/

USE college_db;

CREATE TABLE course
(
    course_id       INT PRIMARY KEY AUTO_INCREMENT,                    -- unique ID, auto generated
    course_name     VARCHAR(100) NOT NULL,                             -- name is required
    course_code     VARCHAR(20) NOT NULL UNIQUE,                       -- no duplicate codes
    duration_months INT NOT NULL CHECK (duration_months > 0),          -- must be greater than zero
    course_fee      DECIMAL(10,2) NOT NULL CHECK (course_fee >= 0),    -- cannot be negative
    status          VARCHAR(20) DEFAULT 'Active'                       -- default value
);

-- Display the table structure
DESCRIBE course;

-- Now 3 tables should be listed
SHOW TABLES;