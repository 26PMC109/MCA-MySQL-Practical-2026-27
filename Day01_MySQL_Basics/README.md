\# Day 01 - MySQL Basics



\## Topics covered

\- Installing and connecting MySQL Server and Workbench

\- Creating and selecting a database (college\_db)

\- CREATE TABLE with data types

\- Constraints: PRIMARY KEY, AUTO\_INCREMENT, NOT NULL, UNIQUE, DEFAULT, CHECK, FOREIGN KEY

\- Testing constraint violations and reading error codes

\- Final assignment: library\_db with BOOK and MEMBER tables



\## Files

| File | Purpose |

|------|---------|

| 01\_database\_creation.sql | Creates and selects college\_db |

| 02\_department\_table.sql | Department table (PK, AI, NN, UQ, DEFAULT) |

| 03\_student\_table.sql | Student table with CHECK and FOREIGN KEY |

| 04\_course\_table.sql | Course table (own solution) |

| 05\_constraint\_testing.sql | Inserts data and tests each constraint |

| Session1\_MySQL\_26PMC109.sql | Final assignment - library\_db |



\## Errors observed (constraints working)

| Error code | Constraint |

|-----------|-----------|

| 1062 | Duplicate PRIMARY KEY / UNIQUE |

| 1364 | NOT NULL column missing |

| 3819 | CHECK constraint violated |

| 1452 | FOREIGN KEY - parent row missing |



\## Learning point

Failed INSERTs still use up AUTO\_INCREMENT values, so the next

successful row (Anu) received student\_id 4 instead of 2.

