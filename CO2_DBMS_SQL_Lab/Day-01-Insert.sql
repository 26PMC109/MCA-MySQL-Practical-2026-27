/*
--------------------------------------------------
Course   : MySQL Practical - CO2
Activity : 1 - Inserting records into tables
Problem  : The college has received registrations from
           students for its training programmes. Insert
           students, training programmes and registrations.
Author   : Alan Varghese
Reg No   : 26PMC109
--------------------------------------------------
Data is chosen so later activities return results:
- Departments MCA / MBA / BCA, cities Kottayam / Idukki /
  Ernakulam / Thrissur, and two students with NULL city
- CGPA 8.5, 7.0, below 6.0 and several >= 8.0
- Names starting with A, ending with a, containing 'an',
  'a' as 2nd letter, and 5-letter names
- A Java programme, and two programmes by the same trainer
- Statuses Registered / Completed / Cancelled, NULL scores
  and one score below 50
--------------------------------------------------
*/

USE placement_db;

-- Task 1: Insert 10 students
-- Columns: StudentID, StudentName, Gender, Department, Semester, CGPA, City
INSERT INTO Students VALUES
(101, 'Anitha',  'F', 'MCA', 2, 8.5, 'Kottayam'),
(102, 'Rahul',   'M', 'MBA', 3, 7.0, 'Idukki'),
(103, 'Meera',   'F', 'MCA', 4, 9.2, 'Ernakulam'),
(104, 'Arjun',   'M', 'BCA', 1, 6.4, 'Kottayam'),
(105, 'Sanjay',  'M', 'MBA', 2, 5.8, NULL),
(106, 'Divya',   'F', 'BCA', 3, 7.8, 'Idukki'),
(107, 'Kiran',   'M', 'MCA', 2, 8.0, 'Ernakulam'),
(108, 'Fathima', 'F', 'MBA', 4, 8.8, 'Thrissur'),
(109, 'Akhil',   'M', 'BCA', 2, 7.2, NULL),
(110, 'Neha',    'F', 'MCA', 3, 7.6, 'Kottayam');

-- Verify students
SELECT * FROM Students;


-- Task 2: Insert 4 training programmes
-- Columns: ProgramID, ProgramName, Trainer, Fee, Duration (days)
-- Mr. Joseph Thomas conducts two programmes (needed for Activities 12 and 13)
INSERT INTO TrainingPrograms VALUES
(1, 'Java Full Stack Development', 'Mr. Joseph Thomas', 8500.00, 45),
(2, 'Python for Data Analytics',   'Ms. Priya Nair',    6000.00, 30),
(3, 'Aptitude and Soft Skills',    'Mr. Joseph Thomas', 2500.00, 15),
(4, 'Cloud Computing with AWS',    'Ms. Anjali Menon',  9500.00, 40);

-- Verify programmes
SELECT * FROM TrainingPrograms;


-- Task 3 and 5: Insert 12 registrations with Registered, Completed and Cancelled
-- Columns: RegistrationID, StudentID, ProgramID, RegistrationDate, Status, Score
-- NULL score = score not received yet (needed for Activity 15)
INSERT INTO Registrations VALUES
(1,  101, 1, '2026-11-02', 'Completed',  88),
(2,  102, 3, '2026-11-03', 'Completed',  72),
(3,  103, 1, '2026-11-03', 'Completed',  92),
(4,  104, 3, '2026-11-05', 'Registered', 45),
(5,  105, 2, '2026-11-06', 'Cancelled',  NULL),
(6,  106, 2, '2026-11-07', 'Registered', 84),
(7,  107, 4, '2026-11-08', 'Completed',  76),
(8,  108, 2, '2026-11-10', 'Completed',  65),
(9,  109, 3, '2026-11-12', 'Cancelled',  NULL),
(10, 110, 4, '2026-11-13', 'Registered', NULL),
(11, 101, 2, '2026-11-15', 'Registered', 58),
(12, 106, 1, '2026-11-18', 'Completed',  70);

-- Verify registrations
SELECT * FROM Registrations;


-- Task 4: Check the variety of the inserted data
SELECT COUNT(*) AS total_students      FROM Students;
SELECT COUNT(*) AS total_programmes    FROM TrainingPrograms;
SELECT COUNT(*) AS total_registrations FROM Registrations;
