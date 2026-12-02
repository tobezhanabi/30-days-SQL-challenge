-- Day 01: Introduction to SQL & Databases - Setup Script
-- Run this in Smss to create today's tables

CREATE TABLE employees (
    employee_id     INT IDENTITY(1,1) PRIMARY KEY,
    first_name      VARCHAR(50)   NOT NULL,
    last_name       VARCHAR(50)   NOT NULL,
    email           VARCHAR(100)  UNIQUE NOT NULL,
    department      VARCHAR(50)   NOT NULL,
    job_title       VARCHAR(100)  NOT NULL,
    salary          INT           NOT NULL,
    hire_date       DATE          NOT NULL,
    is_active       BIT           DEFAULT 1
);
GO

INSERT INTO employees (first_name, last_name, email, department, job_title, salary, hire_date, is_active)
VALUES
    ('Amara',  'Osei',      'amara.osei@techcorp.com',      'Engineering', 'Data Engineer',        72000, '2025-01-15', 1),
    ('Ravi',   'Mehta',     'ravi.mehta@techcorp.com',      'Engineering', 'Backend Developer',    68000, '2025-02-01', 1),
    ('Isla',   'Campbell',  'isla.campbell@techcorp.com',   'Analytics',   'Data Analyst',         55000, '2025-03-10', 1),
    ('Kwame',  'Asante',    'kwame.asante@techcorp.com',    'Analytics',   'Analytics Engineer',   65000, '2025-01-20', 1),
    ('Freya',  'Lindqvist', 'freya.lindqvist@techcorp.com', 'Marketing',   'Marketing Analyst',    52000, '2025-04-05', 1),
    ('Mateo',  'Rivera',    'mateo.rivera@techcorp.com',    'Engineering', 'Senior Data Engineer', 85000, '2025-02-15', 1),
    ('Priya',  'Sharma',    'priya.sharma@techcorp.com',    'Product',     'Product Analyst',      58000, '2025-03-01', 1),
    ('Finn',   'O''Brien',  'finn.obrien@techcorp.com',     'Engineering', 'DevOps Engineer',      70000, '2025-05-12', 1),
    ('Yuki',   'Tanaka',    'yuki.tanaka@techcorp.com',     'Analytics',   'Senior Data Analyst',  67000, '2025-01-08', 1),
    ('Sienna', 'Walsh',     'sienna.walsh@techcorp.com',    'Marketing',   'Growth Analyst',       54000, '2025-06-01', 0);
GO

select * from employees;
-- getting tables
select table_name from
INFORMATION_SCHEMA.TABLES
where TABLE_SCHEMA='dbo'

-- Learnt about Relational databases

-- getting columns
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'employees';


select count (*) as total_rows from employees

-- get number of columns
select count (*) as total_columns from INFORMATION_SCHEMA.COLUMNS
where table_name = 'employees'
