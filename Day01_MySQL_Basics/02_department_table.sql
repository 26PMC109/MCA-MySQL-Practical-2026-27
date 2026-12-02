/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : Department Table Creation
Purpose : Creates a Department table to maintain
          college department information.
Constraints used:
  1. PRIMARY KEY
  2. AUTO_INCREMENT
  3. NOT NULL
  4. UNIQUE
  5. DEFAULT
Author  : Alan Varghese
Date    : 02-12-2026
--------------------------------------------------
*/

USE college_db;

CREATE TABLE department
(
    department_id   INT PRIMARY KEY AUTO_INCREMENT,   -- unique ID, generated automatically
    department_name VARCHAR(50) NOT NULL UNIQUE,      -- required, no duplicates
    building        VARCHAR(50) DEFAULT 'Main Block'  -- used when no value is given
);

SHOW TABLES;
DESCRIBE department;
SHOW CREATE TABLE department;