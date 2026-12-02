# Day 01 - MySQL Basics

## Topics covered

- Installing and connecting MySQL Server and Workbench
- Creating and selecting a database (college_db)
- CREATE TABLE with data types
- Constraints: PRIMARY KEY, AUTO_INCREMENT, NOT NULL, UNIQUE, DEFAULT, CHECK, FOREIGN KEY
- Testing constraint violations and reading error codes
- Final assignment: library_db with BOOK and MEMBER tables

## Files

| File | Purpose |
|------|---------|
| 01_database_creation.sql | Creates and selects college_db |
| 02_department_table.sql | Department table (PK, AI, NN, UQ, DEFAULT) |
| 03_student_table.sql | Student table with CHECK and FOREIGN KEY |
| 04_course_table.sql | Course table (own solution) |
| 05_constraint_testing.sql | Inserts data and tests each constraint |
| Session1_MySQL_26PMC109.sql | Final assignment - library_db |

## Errors observed (constraints working)

| Error code | Constraint |
|------------|------------|
| 1062 | Duplicate PRIMARY KEY / UNIQUE |
| 1364 | NOT NULL column missing |
| 3819 | CHECK constraint violated |
| 1452 | FOREIGN KEY - parent row missing |

## Learning point

Failed INSERTs still use up AUTO_INCREMENT values, so the next
successful row (Anu) received student_id 4 instead of 2.
