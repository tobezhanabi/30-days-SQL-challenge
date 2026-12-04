
# Day 03 – SQL Filtering, Sorting & Result Limiting

## Overview
Day 3 focused on retrieving, filtering, sorting, and limiting records in SQL using PostgreSQL.

The goal was to develop the ability to extract specific information from datasets and answer practical business questions using SQL queries.

## Topics Covered

- ORDER BY
- ASC and DESC
- LIMIT
- FETCH FIRST
- OFFSET
- DISTINCT
- COUNT(DISTINCT)
- IN and NOT IN
- BETWEEN and NOT BETWEEN
- LIKE

## Dataset

**Table:** `online_orders`

The dataset contains 30 records representing customer orders.

### Columns
- order_id
- customer_name
- email
- product_name
- category
- order_amount
- order_date
- region
- is_member

## Practical Exercises

The following business questions were explored:

1. Retrieve orders sorted by order date.
2. Identify the highest-value orders.
3. Retrieve the top 10 orders by order amount.
4. Practise pagination using LIMIT and OFFSET.
5. Identify unique product categories.
6. Count distinct customers and categories.
7. Filter orders from selected regions.
8. Identify orders within a specified price range.
9. Filter orders within specific date ranges.
10. Search for customers using email patterns.
11. Exclude selected categories or regions.
12. Combine multiple filtering conditions to answer business questions.

## Skills Developed

- Sorting records based on specific columns.
- Retrieving top-performing records.
- Managing query results through pagination.
- Identifying unique values in datasets.
- Filtering records using multiple conditions.
- Searching text patterns using LIKE.
- Applying SQL to practical business scenarios.

## Tools Used

- PostgreSQL
- pgAdmin
- SQL

## Files Included

| File | Description |
|---|---|
| `Day03_Exercise.sql` | SQL exercise scripts and queries |
| `Day03_SQL_Report.md` | Documentation of topics and exercises |

## Key Takeaway

Day 3 improved my ability to retrieve meaningful information from relational databases.

I learned how to combine sorting, filtering, and result-limiting techniques to answer business questions more efficiently.

---

**Challenge:** 28 Days of Data Analytics  
**Track:** SQL  
**Day:** 03 of 28
