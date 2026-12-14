/*
--------------------------------------------------
Course  : MySQL Practical - CO2
Session : Day 00 - Setup
Purpose : Creates placement_db and the four tables used in
          all CO2 activities (College Training and
          Placement Management System)
Author  : Alan Varghese
Reg No  : 26PMC109
--------------------------------------------------
*/

CREATE DATABASE IF NOT EXISTS placement_db;
USE placement_db;

-- Students: City can be NULL (needed for Activity 15)
CREATE TABLE IF NOT EXISTS Students
(
    StudentID   INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL,
    Gender      CHAR(1),
    Department  VARCHAR(10),
    Semester    INT,
    CGPA        DECIMAL(3,1),
    City        VARCHAR(30)
);

-- TrainingPrograms: Duration is in days
CREATE TABLE IF NOT EXISTS TrainingPrograms
(
    ProgramID   INT PRIMARY KEY,
    ProgramName VARCHAR(50) NOT NULL,
    Trainer     VARCHAR(50),
    Fee         DECIMAL(10,2),
    Duration    INT
);

-- Registrations: Score can be NULL (needed for Activity 15)
CREATE TABLE IF NOT EXISTS Registrations
(
    RegistrationID   INT PRIMARY KEY,
    StudentID        INT,
    ProgramID        INT,
    RegistrationDate DATE,
    Status           VARCHAR(20),
    Score            INT,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (ProgramID) REFERENCES TrainingPrograms(ProgramID)
);

-- ScholarshipStudents: filled in Activity 4 using a subquery
CREATE TABLE IF NOT EXISTS ScholarshipStudents
(
    StudentID   INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Department  VARCHAR(10),
    CGPA        DECIMAL(3,1)
);

-- Verify
SHOW TABLES;
DESCRIBE Students;
DESCRIBE TrainingPrograms;
DESCRIBE Registrations;
DESCRIBE ScholarshipStudents;
