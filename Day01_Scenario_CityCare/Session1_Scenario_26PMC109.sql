/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - Database Design from a Scenario
Task    : CityCare Hospital database (citycare_db)
Author  : Alan Varghese
Reg No  : 26PMC109
Date    : 05-12-2026
--------------------------------------------------
Entities identified from the scenario:
  1. department  (parent of doctor)
  2. doctor      (child of department, parent of appointment)
  3. patient     (parent of appointment)
  4. appointment (links one patient with one doctor)

Relationships:
  department 1 ---- many doctor
  doctor     1 ---- many appointment
  patient    1 ---- many appointment
--------------------------------------------------
*/


/* ================================================
   STEP 1: Database creation
   ================================================ */

CREATE DATABASE IF NOT EXISTS citycare_db;

USE citycare_db;


/* ================================================
   STEP 2 & 3: CREATE TABLE statements
   Parent tables (department, patient) are created
   before child tables (doctor, appointment) so the
   FOREIGN KEYs have a table to refer to.
   ================================================ */

-- Table 1: DEPARTMENT
CREATE TABLE department
(
    -- Surrogate key, generated automatically
    department_id   INT PRIMARY KEY AUTO_INCREMENT,

    -- Every department has a unique name (e.g. Cardiology)
    department_name VARCHAR(50) NOT NULL UNIQUE,

    -- Floor of the building; ground floor = 0, so negatives are rejected
    floor_number    INT NOT NULL CHECK (floor_number >= 0)
);


-- Table 2: DOCTOR
CREATE TABLE doctor
(
    -- Surrogate key used by other tables
    doctor_id           INT PRIMARY KEY AUTO_INCREMENT,

    -- Medical registration number is unique for every doctor.
    -- VARCHAR because it can contain letters (e.g. 'KMC-10234')
    registration_number VARCHAR(20) NOT NULL UNIQUE,

    -- Full name is mandatory
    doctor_name         VARCHAR(100) NOT NULL,

    -- e.g. Cardiologist, Pediatrician
    specialization      VARCHAR(50) NOT NULL,

    -- No two doctors can share an email address
    email               VARCHAR(100) NOT NULL UNIQUE,

    -- Every doctor must belong to exactly one department:
    -- NOT NULL = must have one, FOREIGN KEY = must be an existing one
    department_id       INT NOT NULL,

    FOREIGN KEY (department_id)
        REFERENCES department(department_id)
);


-- Table 3: PATIENT
CREATE TABLE patient
(
    -- Unique patient ID, generated automatically
    patient_id    INT PRIMARY KEY AUTO_INCREMENT,

    -- Full name is mandatory
    patient_name  VARCHAR(100) NOT NULL,

    -- DATE type stores the date of birth (age can be calculated from it)
    date_of_birth DATE NOT NULL,

    -- Phone must be unique. VARCHAR because phone numbers can
    -- start with 0 or '+' and are never used in calculations
    phone_number  VARCHAR(15) NOT NULL UNIQUE,

    -- Only the 8 standard blood groups are allowed
    blood_group   VARCHAR(3) NOT NULL
        CHECK (blood_group IN ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);


-- Table 4: APPOINTMENT
CREATE TABLE appointment
(
    appointment_id       INT PRIMARY KEY AUTO_INCREMENT,

    -- DATETIME stores both the date and the time of the appointment
    appointment_datetime DATETIME NOT NULL,

    -- The doctor the patient is seeing
    doctor_id            INT NOT NULL,

    -- The patient attending
    patient_id           INT NOT NULL,

    -- Status defaults to 'Scheduled'; CHECK allows only the 3 valid values
    status               VARCHAR(20) NOT NULL DEFAULT 'Scheduled'
        CHECK (status IN ('Scheduled', 'Completed', 'Cancelled')),

    FOREIGN KEY (doctor_id)  REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),

    -- Extra design choice: the scenario mentions scheduling conflicts,
    -- so a doctor cannot have two appointments at the same date and time
    UNIQUE (doctor_id, appointment_datetime)
);


/* ================================================
   STEP 4: Verify the structure
   ================================================ */

SHOW TABLES;
DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;


/* ================================================
   STEP 5: Populate the database
   Parent rows first, then child rows.
   ================================================ */

-- Departments
INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3),
('Orthopedics', 1),
('General Medicine', 0);

SELECT * FROM department;

-- Doctors (department_id must exist in department)
INSERT INTO doctor (registration_number, doctor_name, specialization, email, department_id)
VALUES
('KMC-10234', 'Dr. Anil Menon',    'Cardiologist',   'anil.menon@citycare.com',  1),
('KMC-20511', 'Dr. Sneha Pillai',  'Pediatrician',   'sneha.pillai@citycare.com', 2),
('KMC-30877', 'Dr. Joseph Mathew', 'Orthopedician',  'joseph.mathew@citycare.com', 3);

SELECT * FROM doctor;

-- Patients (valid blood groups, unique phone numbers)
INSERT INTO patient (patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Rohan Das',     '1990-04-12', '9847012345', 'B+'),
('Fathima Rahim', '2018-09-03', '9847023456', 'O+'),
('George Thomas', '1965-01-25', '9847034567', 'AB-');

SELECT * FROM patient;

-- Appointments (status left out on purpose to test the DEFAULT)
INSERT INTO appointment (appointment_datetime, doctor_id, patient_id)
VALUES
('2026-12-10 10:00:00', 1, 1),
('2026-12-10 11:30:00', 2, 2);

-- Appointment with an explicit status
INSERT INTO appointment (appointment_datetime, doctor_id, patient_id, status)
VALUES
('2026-12-01 09:00:00', 3, 3, 'Completed');

SELECT * FROM appointment;


/* ================================================
   STEP 6: Test the constraints
   Run each experiment ONE BY ONE (Ctrl + Enter).
   Every statement below is EXPECTED to fail.
   ================================================ */

-- Experiment 1: Doctor with a department_id that does not exist
-- Expected: Error Code 1452 - Cannot add or update a child row: a foreign key constraint fails
-- Why: department 99 is not in the department table. The FOREIGN KEY only
--      allows department_id values that already exist in the parent table.
INSERT INTO doctor (registration_number, doctor_name, specialization, email, department_id)
VALUES ('KMC-99999', 'Dr. Test Doctor', 'Neurologist', 'test.doctor@citycare.com', 99);


-- Experiment 2: Patient with an invalid blood group ('C+')
-- Expected: Error Code 3819 - Check constraint 'patient_chk_1' is violated
-- Why: 'C+' is not one of the 8 values listed in the CHECK on blood_group.
INSERT INTO patient (patient_name, date_of_birth, phone_number, blood_group)
VALUES ('Invalid Blood', '2000-05-05', '9847045678', 'C+');


-- Experiment 3: Two patients with the same phone number
-- Expected: Error Code 1062 - Duplicate entry '9847012345' for key 'patient.phone_number'
-- Why: phone_number is UNIQUE and '9847012345' already belongs to Rohan Das.
INSERT INTO patient (patient_name, date_of_birth, phone_number, blood_group)
VALUES ('Duplicate Phone', '1995-07-07', '9847012345', 'A+');


-- Experiment 4: Doctor without a name
-- Expected: Error Code 1364 - Field 'doctor_name' doesn't have a default value
-- Why: doctor_name is NOT NULL and has no default, so it cannot be left out.
INSERT INTO doctor (registration_number, specialization, email, department_id)
VALUES ('KMC-88888', 'Dermatologist', 'no.name@citycare.com', 4);


/* ================================================
   Final check: data is unchanged after the failed inserts
   ================================================ */

SELECT * FROM doctor;
SELECT * FROM patient;
