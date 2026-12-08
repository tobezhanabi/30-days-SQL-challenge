-- Day 06: PRIMARY KEY, FOREIGN KEY & Constraints - Exercise Script
-- NovaPay Payment Schema Design
--
-- The exercise for Day 6 is to CREATE these tables yourself with proper constraints.
-- Watch the video for the full requirements, then try building them before checking below.

-- ============================================
-- SOLUTIONS (try the exercise first!)
-- ============================================

-- Task 1: Create the merchants table
DROP TABLE IF EXISTS novapay_transactions;
DROP TABLE IF EXISTS novapay_employees;
DROP TABLE IF EXISTS novapay_merchants;

CREATE TABLE novapay_merchants (
    merchant_id          SERIAL          PRIMARY KEY,
	-- serial makes the aauto-numbering
	merchant_name        VARCHAR(100)    NOT NULL,
    contact_email        VARCHAR(150)    NOT NULL UNIQUE,
    category             VARCHAR(20)     NOT NULL
                         CHECK (category IN ('retail', 'hospitality', 'saas', 'marketplace')),
    monthly_volume_limit NUMERIC(12, 2)  NOT NULL CHECK (monthly_volume_limit > 0),
    onboarded_date       DATE            NOT NULL DEFAULT CURRENT_DATE,
    is_active            BOOLEAN         NOT NULL DEFAULT TRUE
);

INSERT INTO novapay_merchants (merchant_name, contact_email, category, monthly_volume_limit)
VALUES
    ('Bean & Brew',   'hello@beanandbrew.co.uk', 'hospitality', 25000.00),
    ('TechStack Ltd', 'admin@techstack.io',      'saas',        100000.00);

-- Task 2: Create the transactions table
CREATE TABLE novapay_transactions (
    transaction_id  SERIAL          PRIMARY KEY,
   
	-- the next line is how you add a foreign key - references main_table(primary key)
	 merchant_id     INTEGER         NOT NULL
                    REFERENCES novapay_merchants(merchant_id)
                    ON DELETE CASCADE,
    amount          NUMERIC(12, 2)  NOT NULL CHECK (amount > 0),
    currency        VARCHAR(3)      NOT NULL DEFAULT 'GBP'
                    CHECK (currency IN ('GBP', 'EUR', 'USD')),
    status          VARCHAR(20)     NOT NULL
                    CHECK (status IN ('pending', 'completed', 'failed', 'refunded')),
    created_at      TIMESTAMP       NOT NULL DEFAULT NOW()
);

INSERT INTO novapay_transactions (merchant_id, amount, currency, status)
VALUES
    (1, 49.99,  'GBP', 'completed'),
    (1, 120.00, 'GBP', 'pending');

-- Task 3: Create the employees table
CREATE TABLE novapay_employees (
    employee_id  SERIAL          PRIMARY KEY,
    full_name    VARCHAR(100)    NOT NULL,
    email        VARCHAR(150)    NOT NULL UNIQUE,
    department   VARCHAR(30)     NOT NULL
                 CHECK (department IN ('engineering', 'operations', 'compliance', 'sales')),
    role_level   VARCHAR(20)     NOT NULL
                 CHECK (role_level IN ('junior', 'mid', 'senior', 'lead', 'head')),
    salary       NUMERIC(10, 2)  NOT NULL
                 CHECK (salary >= 25000 AND salary <= 250000),
    start_date   DATE            NOT NULL DEFAULT CURRENT_DATE,
    is_active    BOOLEAN         NOT NULL DEFAULT TRUE
);

INSERT INTO novapay_employees (full_name, email, department, role_level, salary)
VALUES
    ('Tariq Hassan',  'tariq@novapay.co.uk',  'engineering', 'senior', 75000.00),
    ('Priya Sharma',  'priya@novapay.co.uk',  'compliance',  'lead',   85000.00);

--
-- Duplicate email - violates UNIQUE
INSERT INTO novapay_merchants (merchant_name, contact_email, category, monthly_volume_limit)
VALUES ('Duplicate Shop', 'ops@highstreetgoods.co.uk', 'retail', 100000);

select * from novapay_merchants

--  this will fail the check for the novapy_merchant table
-- the check for category
-- (category IN ('retail', 'hospitality', 'saas', 'marketplace')) as you can see school is not there
INSERT INTO novapay_merchants (merchant_name, contact_email, category, monthly_volume_limit)
VALUES ('cate Shop', 'ops@highstreetgoods.com', 'school', 100000);

-- Negative amount - violates CHECK
-- NUMERIC(12, 2)  NOT NULL CHECK (amount > 0)
-- the code above state that amount column can't be null(empty) and must be above zero
INSERT INTO novapay_transactions (merchant_id, amount, currency, status)
VALUES (1, -50.00, 'GBP', 'pending');

-- Non-existent merchant - violates FK
-- 999 is not yet on the primary key 
-- 
INSERT INTO novapay_transactions (merchant_id, amount, currency, status)
VALUES (999, 100.00, 'GBP', 'pending');

-- listing constraints on a table
select * from information_schema.table_constraints 
where table_name ='novapay_transactions'
--  Test CASCADE delete
-- First add some transactions
INSERT INTO novapay_transactions (merchant_id, amount, currency, status)
VALUES (1, 150.00, 'GBP', 'completed'), (1, 200.00, 'EUR', 'pending');

SELECT COUNT(*) FROM novapay_transactions WHERE merchant_id = 1;
-- Should show 2

DELETE FROM novapay_merchants WHERE merchant_id = 1;

SELECT COUNT(*) FROM novapay_transactions WHERE merchant_id = 1;
-- Should show 0 (CASCADE deleted them)

--  Add UNIQUE constraint on merchant_id + currency combo
ALTER TABLE novapay_transactions
ADD CONSTRAINT unique_merchant_currency UNIQUE (merchant_id, currency);

-- Test: insert two with same merchant + currency (second should fail)
INSERT INTO novapay_transactions (merchant_id, amount, currency, status)
VALUES (2, 100.00, 'GBP', 'pending');

INSERT INTO novapay_transactions (merchant_id, amount, currency, status)
VALUES (2, 200.00, 'GBP', 'completed');
-- Should fail: duplicate (merchant_id=2, currency='GBP
where table_name = 'novapay_transactions'
