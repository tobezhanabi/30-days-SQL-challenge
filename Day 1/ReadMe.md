
# Day 1: Introduction to SQL & Relational Databases

## Overview

Day 1 focused on understanding relational databases, creating database tables, inserting records, and retrieving information using SQL.

I worked with an employee database containing information about employees, their departments, job titles, salaries, employment dates, and employment status.

## Learning Objectives

By completing this exercise, I practised:

- Understanding relational databases.
- Creating database tables using CREATE TABLE.
- Understanding columns, rows, and data types.
- Defining primary keys.
- Applying database constraints.
- Inserting multiple records using INSERT INTO.
- Retrieving records using SELECT.
- Counting records using COUNT().
- Exploring database metadata using INFORMATION_SCHEMA.

## 1. Database Table Creation

Created an `employees` table with the following columns:

| Column | Data Type | Description |
|---|---|---|
| employee_id | INT | Unique employee identifier |
| first_name | VARCHAR(50) | Employee's first name |
| last_name | VARCHAR(50) | Employee's last name |
| email | VARCHAR(100) | Employee's unique email |
| department | VARCHAR(50) | Employee's department |
| job_title | VARCHAR(100) | Employee's job title |
| salary | INT | Employee's salary |
| hire_date | DATE | Employee's hiring date |
| is_active | BIT | Employment status |

### Constraints Applied

- PRIMARY KEY: Ensures each employee has a unique identifier.
- IDENTITY(1,1): Automatically generates employee IDs.
- NOT NULL: Prevents required columns from containing NULL values.
- UNIQUE: Prevents duplicate email addresses.
- DEFAULT 1: Sets employee status to active when no value is provided.

## 2. Inserting Records

Used `INSERT INTO` to populate the employees table with 10 employee records.

The records included employees from:

- Engineering
- Analytics
- Marketing
- Product

## 3. Retrieving Data

Used SELECT statements to retrieve employee records.

```sql
SELECT * FROM employees;
```

## 4. Exploring Database Metadata

Used INFORMATION_SCHEMA to inspect the database structure.

### Retrieve Table Names

```sql
SELECT table_name
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'dbo';
```

### Retrieve Column Names and Data Types

```sql
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
AND TABLE_NAME = 'employees';
```

## 5. Counting Records and Columns

### Count Total Employees

```sql
SELECT COUNT(*) AS total_rows
FROM employees;
```

### Count Total Columns

```sql
SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'employees';
```

## Key Findings

- Created one relational database table.
- Successfully inserted 10 employee records.
- Identified 9 columns in the employees table.
- Explored table and column metadata.
- Retrieved employee records using SELECT.
- Practised database constraints and data types.

## Key Takeaways

1. A relational database stores structured information in tables.
2. Tables contain rows and columns.
3. Primary keys uniquely identify records.
4. Constraints help maintain data integrity.
5. INFORMATION_SCHEMA provides information about database objects.
6. SQL can retrieve both business data and database metadata.

## Tools Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)

## Learning Resource

[30-Day SQL Challenge](https://github.com/sdw-online/30-Day-SQL-Challenge)

---

**Challenge:** 30 Days of SQL

**Progress:** Day 1 Completed
