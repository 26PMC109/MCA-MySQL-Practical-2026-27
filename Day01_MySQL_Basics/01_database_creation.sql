/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : Database Creation
Purpose : Creates a database named college_db
Author  : Alan Varghese
Date    : 02-12-2026
--------------------------------------------------
*/

CREATE DATABASE IF NOT EXISTS college_db;

-- List all databases to confirm creation
SHOW DATABASES;

-- Select the database for subsequent operations
USE college_db;

-- Display the currently selected database
SELECT DATABASE();