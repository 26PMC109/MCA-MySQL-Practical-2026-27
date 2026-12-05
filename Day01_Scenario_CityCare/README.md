# Day 01 Scenario - CityCare Hospital Database

**Student:** Alan Varghese | **Register Number:** 26PMC109 | **Date:** 05-12-2026

**Script:** [Session1_Scenario_26PMC109.sql](Session1_Scenario_26PMC109.sql)

## Database design

| Table | Purpose | Key constraints |
|-------|---------|-----------------|
| department | Hospital departments | PK, name UNIQUE, floor CHECK >= 0 |
| doctor | Doctors | PK, registration number UNIQUE, email UNIQUE, FK to department |
| patient | Patients | PK, phone UNIQUE, CHECK on blood group |
| appointment | Links a patient and a doctor | PK, FK to doctor and patient, status DEFAULT 'Scheduled' |

Relationships: one department has many doctors; one doctor and one patient can have many appointments.

Extra design choice: UNIQUE (doctor_id, appointment_datetime) stops a doctor being booked twice at the same time.

## Step 4: Verify the structure

![SHOW TABLES](screenshots/01_show_tables.png)
![department](screenshots/02_describe_department.png)
![doctor](screenshots/03_describe_doctor.png)
![patient](screenshots/04_describe_patient.png)
![appointment](screenshots/05_describe_appointment.png)

## Step 5: Populate the database

![department data](screenshots/06_department_data.png)
![doctor data](screenshots/07_doctor_data.png)
![patient data](screenshots/08_patient_data.png)

Appointments 1 and 2 were inserted without a status, so they got the DEFAULT value 'Scheduled'.

![appointment data](screenshots/09_appointment_data.png)

## Step 6: Constraint tests

| Test | Error | Why |
|------|-------|-----|
| Doctor with department_id 99 | 1452 | FOREIGN KEY - department 99 does not exist |
| Patient with blood group 'C+' | 3819 | CHECK - 'C+' is not a valid blood group |
| Patient with an existing phone | 1062 | UNIQUE - phone number already used |
| Doctor without a name | 1364 | NOT NULL - doctor_name is required |

![Test 1](screenshots/10_exp1_foreign_key.png)
![Test 2](screenshots/11_exp2_check.png)
![Test 3](screenshots/12_exp3_unique.png)
![Test 4](screenshots/13_exp4_not_null.png)

## What I learned

- Parent tables must be created before child tables because of FOREIGN KEYs.
- CHECK can limit a column to a fixed list of values (blood group, status).
- DEFAULT fills in a value automatically when none is given.
- Each failed test shows a constraint protecting the data.
