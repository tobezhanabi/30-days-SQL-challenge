# **Day 04 – SQL: Aggregate Functions & GROUP BY**

**Challenge:** 28 Days of Data Analytics Challenge\
**Track:** SQL\
**Day:** 04\
**Topic:** Aggregate Functions, GROUP BY, HAVING and Monthly Summaries\
**Database:** PostgreSQL

## **1. Overview**

Today's exercise focuses on using SQL aggregate functions to summarise transaction data.

Instead of examining individual transactions, I use aggregate functions to calculate useful business metrics, such as total transactions, average transaction amounts, highest transactions and lowest transactions.

I also practise grouping records by department, payment method, sales representative and month.

Finally, I explore the difference between `WHERE` and `HAVING` when filtering aggregated data.

## **2. Dataset**

**Table:** `client_transactions`

The dataset contains 120 transaction records across five departments.

| Department | Records |
| ---------- | ------- |
| Retail     | 24      |
| Corporate  | 24      |
| Government | 24      |
| Healthcare | 24      |
| Technology | 24      |
| **Total**  | **120** |

### **Table columns**

| Column           | Description                                 |
| ---------------- | ------------------------------------------- |
| transaction_id   | Unique transaction identifier               |
| client_name      | Name of the client                          |
| department       | Department responsible for the transaction  |
| amount           | Transaction amount                          |
| transaction_date | Date of transaction                         |
| payment_method   | Payment method used                         |
| sales_rep        | Sales representative                        |
| is_refund        | Indicates whether a transaction is a refund |

## **3. Learning Objectives**

By the end of this exercise, I should be able to:

- Use aggregate functions to calculate summaries.
- Count records and distinct values.
- Calculate total and average values.
- Identify maximum and minimum values.
- Group records using one or multiple columns.
- Sort grouped results using aggregate values.
- Extract months from dates.
- Understand the difference between `WHERE` and `HAVING`.
- Filter grouped results using aggregate conditions.

## **4. Concepts and Queries Practised**

### **A. COUNT()**

`COUNT()` returns the number of records or non-NULL values in a column.

```
-- Count all transactions
SELECT COUNT(*) AS transaction_count
FROM client_transactions;

-- Count non-NULL department values
SELECT COUNT(department) AS department_count
FROM client_transactions;

-- Count unique departments and sales representatives
SELECT
    COUNT(DISTINCT department) AS department_count_unique,
    COUNT(DISTINCT sales_rep) AS sales_rep_count_unique
FROM client_transactions;
```

**Key differences:**

- `COUNT(*)` counts all rows.
- `COUNT(column)` counts non-NULL values.
- `COUNT(DISTINCT column)` counts unique, non-NULL values.

### **B. SUM() and AVG()**

`SUM()` calculates the total of numeric values.

`AVG()` calculates the average of numeric values.

```
-- Total transaction amount
SELECT SUM(amount) AS total_amount
FROM client_transactions;

-- Average transaction amount
SELECT
    ROUND(AVG(amount), 2) AS avg_amount
FROM client_transactions;
```

`ROUND()` rounds the average to two decimal places.

### **C. MAX() and MIN()**

- `MAX()` returns the highest value.
- `MIN()` returns the lowest value.

```
SELECT
    MAX(amount) AS max_amount,
    MIN(amount) AS min_amount
FROM client_transactions;
```

These functions are useful when identifying the largest and smallest transactions in a dataset.

### **D. GROUP BY**

`GROUP BY` groups rows with matching values together, allowing aggregate functions to calculate results for each group.

Example: summarising transactions by department.

```
SELECT
    department,
    COUNT(*) AS total_transactions,
    SUM(amount) AS department_amount
FROM client_transactions
GROUP BY department
ORDER BY department_amount DESC;
```

This query:

1. Groups transactions by department.
2. Counts transactions in each department.
3. Calculates the total transaction amount per department.
4. Sorts departments by total amount in descending order.

**Important:** When selecting a regular column alongside aggregate results, that column generally needs to appear in the `GROUP BY` clause.

### **E. GROUP BY Multiple Columns**

We can group data using more than one column.

Example: summarising transactions by department and payment method.

```
SELECT
    department,
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(amount) AS department_amount
FROM client_transactions
GROUP BY department, payment_method
ORDER BY department ASC, department_amount DESC;
```

This produces a separate summary for every department/payment-method combination.

For example:

- Retail + Cash
- Retail + Credit Card
- Corporate + Bank Transfer
- Healthcare + Wire Transfer

This is useful when analysing how different categories interact.

### **F. GROUP BY Using Column Positions**

PostgreSQL allows us to use column positions instead of column names in `GROUP BY` and `ORDER BY`.

```
SELECT
    department,
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(amount) AS department_amount
FROM client_transactions
GROUP BY 1, 2
ORDER BY 1 ASC, 4 DESC;
```

Explanation:

- `1` represents department.
- `2` represents payment_method.
- `4` represents department_amount in the SELECT list.

This makes queries shorter, although using actual column names can make them easier to understand.

### **G. Grouping Transactions by Month**

We can extract months from dates using PostgreSQL date functions.

```
SELECT
    EXTRACT(MONTH FROM transaction_date) AS month_number,
    TO_CHAR(transaction_date, 'Month') AS month_name,
    SUM(amount) AS department_amount
FROM client_transactions
GROUP BY
    EXTRACT(MONTH FROM transaction_date),
    TO_CHAR(transaction_date, 'Month')
ORDER BY month_number;
```

**Functions used:**

- `EXTRACT()` retrieves a specific part of a date.
- `TO_CHAR()` formats a date into readable text.

For example:

`EXTRACT(MONTH FROM transaction_date)` returns `1` for January.

`TO_CHAR(transaction_date, 'Month')` returns the month name.

We use the month number to ensure the results appear in calendar order rather than alphabetical order.

### **H. WHERE vs HAVING**

One of the most important concepts in today's exercise.

Both clauses filter data, but they work at different stages.

| WHERE                                    | HAVING                      |
| ---------------------------------------- | --------------------------- |
| Filters individual rows                  | Filters grouped results     |
| Works before GROUP BY                    | Works after GROUP BY        |
| Filters raw records                      | Filters aggregated results  |
| Cannot directly use aggregate conditions | Can use aggregate functions |

Example: finding sales representatives whose non-refund transaction totals are at least 200,000.

```
SELECT
    sales_rep,
    SUM(amount) AS total_amount
FROM client_transactions
WHERE is_refund = FALSE
GROUP BY sales_rep
HAVING SUM(amount) >= 200000
ORDER BY total_amount DESC;
```

**What happens here?**

1. `WHERE` removes refund transactions.
2. `GROUP BY` groups transactions by sales representative.
3. `SUM()` calculates each representative's total.
4. `HAVING` keeps representatives whose totals are at least 200,000.
5. `ORDER BY` sorts the results.

### **I. Combining WHERE, GROUP BY and HAVING**

Final exercise:

**Which departments recorded more than 75,000 in cash transactions?**

```
SELECT
    department,
    SUM(amount) AS total_amount
FROM client_transactions
WHERE payment_method = 'Cash'
GROUP BY department
HAVING SUM(amount) > 75000;
```

The query:

1. Filters transactions to include only cash payments.
2. Groups the remaining transactions by department.
3. Calculates the total cash transaction amount per department.
4. Returns departments whose totals exceed 75,000.

## **5. SQL Logical Processing Order**

Today's exercise also introduces an important SQL concept: the logical order in which SQL processes a query.

The simplified order is:

| Order | Clause   | Purpose                                 |
| ----- | -------- | --------------------------------------- |
| 1     | FROM     | Identifies the source table             |
| 2     | WHERE    | Filters individual records              |
| 3     | GROUP BY | Groups records                          |
| 4     | HAVING   | Filters groups                          |
| 5     | SELECT   | Calculates and returns selected columns |
| 6     | ORDER BY | Sorts the results                       |

This explains why we use `HAVING` instead of `WHERE` when filtering using aggregate functions.

## **6. Skills Developed**

Through this exercise, I practised:

- Data summarisation using aggregate functions.
- Counting unique records and categories.
- Calculating totals and averages.
- Identifying maximum and minimum values.
- Grouping data across multiple dimensions.
- Analysing monthly transaction patterns.
- Filtering records before aggregation.
- Filtering grouped results after aggregation.
- Writing more advanced PostgreSQL queries.

## **7. Key Takeaway**

Aggregate functions turn individual records into meaningful business metrics.

`GROUP BY` allows us to analyse those metrics across different categories, while `WHERE` and `HAVING` give us control over which records and groups appear in the final results.

Understanding these concepts is essential for real-world data analysis because analysts frequently need to summarise large datasets and extract meaningful insights.

## **8. Project Files**

```
SQL/
└── Day-04/
    ├── Day04_SQL_Exercise.sql
    └── README.md
```

**Challenge:** 28 Days of Data Analytics Challenge

**Track:** SQL

**Day:** 04 – Aggregate Functions & GROUP BY

**One small correction to your original SQL:** In your MAX/MIN query, remember the comma after `MAX(amount) AS max_amount`. Otherwise, PostgreSQL will return a syntax error.
