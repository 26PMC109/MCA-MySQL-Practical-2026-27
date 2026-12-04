# Day 01 Follow-up - Managing and Querying the College Database

**Student:** Alan Varghese | **Register Number:** 26PMC109 | **Date:** 04-12-2026

**Script:** [Session1_Followup_26PMC109.sql](Session1_Followup_26PMC109.sql)

## Topics covered

- Inserting more data (INSERT with multiple rows and subqueries)
- Modifying data (UPDATE, DELETE, safe update mode)
- FOREIGN KEY behaviour when deleting a parent row
- Changing table structure (ALTER TABLE ADD / MODIFY / DROP)
- Querying (WHERE with AND, LIKE, ORDER BY, COUNT, AVG, GROUP BY, INNER JOIN)

---

## Part A: Populating the Database

Inserted 2 departments (Science, Arts), 4 students and 3 courses.
The course INSERT uses `duration_months` and `course_fee`, matching my course table from Section 9.

![Part A - insert data](screenshots/00_insert_data.png)

---

## Part B: Modifying Data (UPDATE and DELETE)

### Exercise 1: Update a single record

```sql
UPDATE student
SET department_id = 2
WHERE student_name = 'Arun Kumar';
```

Result: 1 row matched and changed. Arun Kumar now belongs to department 2 (Commerce).

![Exercise 1](screenshots/01_update_single.png)

### Exercise 2: Update multiple records (fees +10%)

```sql
UPDATE course
SET course_fee = course_fee * 1.10;
```

Result: 3 rows changed. Fees became 49500.00, 33000.00 and 27500.00.

![Exercise 2](screenshots/02_update_fees.png)

### Exercise 3: Delete a record

```sql
DELETE FROM student
WHERE student_name = 'Amit Singh';
```

Result: 1 row deleted. The student table now has 5 students.

![Exercise 3](screenshots/03_delete_student.png)

### Exercise 4: Safe delete practice

```sql
DELETE FROM department
WHERE department_id = 3;
```

**What happened:** the Science department was deleted (1 row affected).

**Why:** the FOREIGN KEY in the student table stops a department from being deleted while
any student still refers to it (MySQL gives Error 1451: Cannot delete or update a parent row).
Amit Singh was the only Science student, and he was deleted in Exercise 3, so no student
referred to department 3 any more and the delete was allowed.

![Exercise 4](screenshots/04_delete_department.png)

> Note: `SET SQL_SAFE_UPDATES = 0` is used before UPDATE/DELETE because Workbench's safe
> update mode blocks changes whose WHERE clause does not use a key column. It is set back
> to 1 straight afterwards.

---

## Part C: Altering Table Structure

### Exercise 5: Add a new column

```sql
ALTER TABLE student
ADD phone_number VARCHAR(15);
```

Result: DESCRIBE student shows 8 columns, with `phone_number varchar(15)` added at the end.

![Exercise 5](screenshots/05_add_column.png)

### Exercise 6: Modify a column

```sql
ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100) NOT NULL;
```

Result: `student_name` changed from varchar(60) to varchar(100). NOT NULL is repeated so the
constraint is kept, because MODIFY replaces the whole column definition.

![Exercise 6](screenshots/06_modify_column.png)

### Exercise 7: Drop a column

```sql
ALTER TABLE department
DROP COLUMN building;
```

Result: the department table now has only `department_id` and `department_name`.

![Exercise 7](screenshots/07_drop_column.png)

---

## Part D: Querying Data

### Exercise 8: Filtering with AND

```sql
SELECT *
FROM student
WHERE age > 20
AND department_id = 1;
```

Result: 0 rows. The department 1 students are Priya (19) and Meera (20); neither is older
than 20. Arun (21) moved to department 2 in Exercise 1.

![Exercise 8](screenshots/08_and_filter.png)

### Exercise 9: Pattern matching with LIKE

```sql
SELECT *
FROM student
WHERE email LIKE '%@gmail.com';
```

Result: 5 rows. `%` matches any characters before `@gmail.com`.

![Exercise 9](screenshots/09_like.png)

### Exercise 10: Sorting results

```sql
SELECT *
FROM student
ORDER BY admission_date DESC;
```

Result: newest admission first (Meera, 2026-07-10) and oldest last (Rahul, 2025-06-01).

![Exercise 10](screenshots/10_order_by.png)

### Exercise 11: Aggregation (COUNT, AVG)

```sql
SELECT COUNT(*) AS total_students FROM student;
SELECT AVG(age) AS average_age FROM student;
```

Result: total_students = 5, average_age = 20.2000.

![Exercise 11](screenshots/11_count_avg.png)

### Exercise 12: Grouping data (GROUP BY)

```sql
SELECT department_id, COUNT(*) AS total_students
FROM student
GROUP BY department_id;
```

Result: department 1 has 2 students, department 2 has 3 students.

![Exercise 12](screenshots/12_group_by.png)

### Exercise 13: Joining tables (INNER JOIN)

```sql
SELECT s.student_name, s.email, d.department_name
FROM student s
INNER JOIN department d
ON s.department_id = d.department_id;
```

Result: 5 rows showing each student's name and email with the department name
(Commerce or Computer Applications) taken from the department table.

![Exercise 13](screenshots/13_inner_join.png)

---

## What I learned

- UPDATE and DELETE without a WHERE clause change every row, so the WHERE clause must be checked first.
- A FOREIGN KEY protects related data: a parent row cannot be deleted while child rows use it.
- ALTER TABLE changes the structure of a table without losing its existing data.
- GROUP BY with COUNT summarises rows, and INNER JOIN combines related tables using a common column.
