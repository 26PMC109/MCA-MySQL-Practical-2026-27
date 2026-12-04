/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - Follow-up Exercises
Topics  : INSERT, UPDATE, DELETE, ALTER TABLE,
          WHERE / LIKE / ORDER BY, COUNT / AVG,
          GROUP BY, INNER JOIN
Author  : Alan Varghese
Reg No  : 26PMC109
Date    : 04-12-2026
--------------------------------------------------
*/

/* Part A: Inserting sample data */
USE college_db;
INSERT INTO department (department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D');
SELECT * FROM department;
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
(
    'Priya Sharma',
    'priya@gmail.com',
    19,
    '2026-06-15',
    (SELECT department_id FROM department
     WHERE department_name = 'Computer Applications')
),
(
    'Rahul Nair',
    'rahul.nair@gmail.com',
    22,
    '2025-06-01',
    (SELECT department_id FROM department
     WHERE department_name = 'Commerce')
),
(
    'Meera Joseph',
    'meera@gmail.com',
    20,
    '2026-07-10',
    (SELECT department_id FROM department
     WHERE department_name = 'Computer Applications')
),
(
    'Amit Singh',
    'amit@gmail.com',
    18,
    '2026-06-20',
    (SELECT department_id FROM department
     WHERE department_name = 'Science')
);
SELECT * FROM student;

INSERT INTO course
(course_name, course_code, duration_months, course_fee, status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

SELECT * FROM COURSE;


SELECT * FROM department;
SELECT * FROM student;
SELECT * FROM COURSE;


/* Part B: Modifying Data (UPDATE & DELETE) */
/*Exercise 1: Update a single record */
-- Exercise 1: Update a single record
/*The student 'Arun Kumar' (inserted in Section 10) has moved to a new department. Update his department_id to 2 (Commerce) */

-- Check Arun Kumar's current department (should be 1)
SELECT * FROM student
WHERE student_name = 'Arun Kumar';

SET SQL_SAFE_UPDATES = 0;

-- Move Arun Kumar to Commerce (department_id = 2)
UPDATE student
SET department_id = 2
WHERE student_name = 'Arun Kumar';

-- Enable safe update mode
SET SQL_SAFE_UPDATES = 1;

-- Verify the update (department_id should now be 2)
SELECT * FROM student
WHERE student_name = 'Arun Kumar';
 

/* Exercise 2: Update multiple records */
/* The college has decided to increase the fee of all courses by 10%. Write an UPDATE statement to apply this change to the course table.
*/
-- Exercise 2: Increase all course fees by 10%

-- Disable safe update mode temporarily
SET SQL_SAFE_UPDATES = 0;

-- Increase course fees by 10%
UPDATE course
SET course_fee = course_fee * 1.10;

-- Enable safe update mode again
SET SQL_SAFE_UPDATES = 1;

-- Display updated course records
SELECT * FROM course;




-- Exercise 3: Delete Amit Singh if the record exists

-- Check whether Amit Singh exists
 
-- Display Amit Singh's record
SELECT * FROM student
WHERE student_name = 'Amit Singh';

-- Delete Amit Singh
SET SQL_SAFE_UPDATES = 0;

-- Delete Amit Singh
DELETE FROM student
WHERE student_name = 'Amit Singh';

-- Enable safe update mode
SET SQL_SAFE_UPDATES = 1;
-- Verify deletion
SELECT * FROM student; 




/*Exercise 4: Safe delete practice
Try to delete the 'Science' department (which has department_id = 3). What happens? Why?*/
-- Exercise 4: Delete the Science department

DELETE FROM department
WHERE department_id = 3;

SELECT * FROM department;

/* Answer:
   - If a student still belongs to Science, MySQL refuses with
     Error Code 1451: Cannot delete or update a parent row:
     a foreign key constraint fails. The FOREIGN KEY in the student
     table protects the link, so a department in use cannot be deleted.
   - In this script Amit Singh (the only Science student) was deleted
     in Exercise 3, so no student refers to department 3 any more and
     the DELETE succeeds.
*/


/*Part C: Altering Table Structure*/
/* Exercise 5: Add a new column
The college wants to track the phone numbers of students. Write an ALTER TABLE statement to add a column named phone_number of type VARCHAR(15) to the student table.
*/
/* Exercise 5: Add phone_number column to student table */

DESCRIBE student;
ALTER TABLE student
ADD phone_number VARCHAR(15);

-- Verify the new column
DESCRIBE student;



/*Exercise 6: Modify a column
The student_name column is currently VARCHAR(60). The college wants to allow longer names. Write an ALTER TABLE statement to change it to VARCHAR(100).
*/

DESCRIBE student;
-- Exercise 6: Modify student_name column to VARCHAR(100)
ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100) NOT NULL;

-- Verify the change
DESCRIBE student;

/*Exercise 7: Drop a column
The college has decided that the building column in the department table is no longer needed. Write an ALTER TABLE statement to remove it.
*/
-- Exercise 7: Drop building column from department table
ALTER TABLE department
DROP COLUMN building;

-- Verify the change
DESCRIBE department;

/*Part D: Querying Data (The Next Level)
*/
/*Exercise 8: Basic filtering with AND/OR
Write a query to find all students who are older than 20 AND belong to department_id 1.
*/
-- Exercise 8: Find students older than 20
-- who belong to department_id 1

SELECT *
FROM student
WHERE age > 20
AND department_id = 1; 

/* Exercise 9: Pattern matching with LIKE
Write a query to find all students whose email address ends with @gmail.com.
*/
-- Exercise 9: Find students whose email ends with @gmail.com

SELECT *
FROM student
WHERE email LIKE '%@gmail.com';

/* Exercise 10: Sorting results
Write a query to list all students, sorted by their admission_date in descending order (newest first)*/
-- Exercise 10: Sort students by admission_date (newest first)

SELECT *
FROM student
ORDER BY admission_date DESC;

/*Exercise 11: Aggregation (COUNT, AVG)
Write a query to find the total number of students in the student table.
Write another query to find the average age of all students.
*/

-- Exercise 11 (a): Find the total number of students
SELECT COUNT(*) AS total_students
FROM student;

-- Exercise 11 (b): Find the average age of students
SELECT AVG(age) AS average_age
FROM student;

/*Exercise 12: Grouping data (GROUP BY)
Write a query to find the number of students in each department. Display the department_id and the count.
*/
-- Exercise 12: Count the number of students in each department

SELECT department_id, COUNT(*) AS total_students
FROM student
GROUP BY department_id;

/*Exercise 13: Joining tables (INNER JOIN)
Write a query to display the student name, their email, and the department name they belong to.
*/
-- Exercise 13: Join student and department tables

SELECT
    s.student_name,
    s.email,
    d.department_name
FROM student s
INNER JOIN department d
ON s.department_id = d.department_id;
     

  

 
 


 
