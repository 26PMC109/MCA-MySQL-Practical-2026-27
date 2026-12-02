/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - Final Individual Assignment
Purpose : Creates library_db with BOOK and MEMBER tables
Author  : Alan Varghese
Reg No  : 26PMC109
Date    : 02-12-2026
--------------------------------------------------
*/

CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

-- BOOK table
CREATE TABLE book
(
    book_id          INT PRIMARY KEY AUTO_INCREMENT,          -- primary key, auto-increment
    title            VARCHAR(150) NOT NULL,                   -- not null
    isbn             VARCHAR(20) UNIQUE,                      -- unique
    price            DECIMAL(8,2) CHECK (price > 0),          -- greater than zero
    publication_year INT CHECK (publication_year >= 1900)     -- at least 1900
);

-- MEMBER table
CREATE TABLE member
(
    member_id       INT PRIMARY KEY AUTO_INCREMENT,           -- primary key, auto-increment
    member_name     VARCHAR(60) NOT NULL,                     -- not null
    email           VARCHAR(100) UNIQUE,                      -- unique
    membership_type VARCHAR(20) DEFAULT 'Regular',            -- default value
    age             INT CHECK (age >= 18)                     -- at least 18
);

-- Submission checks
SHOW TABLES;
DESCRIBE book;
DESCRIBE member;