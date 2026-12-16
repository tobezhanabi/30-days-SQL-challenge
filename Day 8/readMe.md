# Day 08: Handling NULL Values in SQL

## 1. Overview

Day 8 focused on understanding and handling `NULL` values in SQL using a coffee shop menu dataset for a fictional business called **Bean & Leaf Coffee Shop**.

The objective was to understand how missing values affect queries, calculations, aggregate functions, and data presentation.

**Dataset:** `menu_items`

**Total Records:** 20

**Topics Covered:**
- Understanding NULL values
- Identifying missing values
- `IS NULL` and `IS NOT NULL`
- `COUNT()` and NULL behaviour
- `COALESCE()`
- `NULLIF()`
- Handling NULL values in calculations
- NULL values in aggregate functions
- Sorting NULL values using `NULLS FIRST`

## 2. Database Structure

Created a `menu_items` table containing the following columns:

| Column | Description |
|---|---|
| item_id | Unique item identifier (Primary Key) |
| item_name | Name of the menu item |
| category | Menu category |
| sell_price | Selling price |
| cost_price | Cost of purchasing or producing the item |
| stock_quantity | Available stock |
| supplier_name | Supplier's name |
| supplier_email | Supplier's email address |

The dataset intentionally included missing values to simulate real-world database situations.

## 3. NULL Distribution Investigation

The dataset contained three intentional NULL patterns:

| Column | Expected Missing Values |
|---|---:|
| supplier_name | 8 |
| category | 4 |
| cost_price | 5 |

Used `COUNT(*)` and `COUNT(column_name)` to identify missing values.

**Query:**
```sql
SELECT
    COUNT(*) - COUNT(supplier_name) AS missing_supplier,
    COUNT(*) - COUNT(category) AS missing_category,
    COUNT(*) - COUNT(cost_price) AS missing_cost
FROM menu_items;
```

**Key Learning:**

- `COUNT(*)` counts all rows.
- `COUNT(column_name)` counts only non-NULL values.
- Subtracting the two helps identify the number of missing values in a column.

## 4. Identifying NULL Values

Used `IS NULL` to retrieve menu items without recorded cost prices.

```sql
SELECT *
FROM menu_items
WHERE cost_price IS NULL;
```

This helped identify items whose cost prices had not been recorded.

**Important:** SQL uses `IS NULL` rather than `= NULL` when checking for missing values.

## 5. Handling NULL with COALESCE()

Practiced using `COALESCE()` to replace NULL values with meaningful fallback values.

### A. Replacing Missing Supplier Information

```sql
SELECT
    item_id,
    item_name,
    sell_price,
    cost_price,
    COALESCE(supplier_name, 'Assign a supplier') AS supplier_assigned_list,
    COALESCE(supplier_email, 'No supplier assigned yet') AS supplier_email_list
FROM menu_items
ORDER BY item_id;
```

This allowed missing supplier information to be displayed as readable messages without modifying the original table.

### B. Handling Missing Cost Prices in Calculations

```sql
SELECT
    item_name,
    category,
    sell_price,
    cost_price,
    sell_price - COALESCE(cost_price, 1.22) AS profit
FROM menu_items;
```

Used `COALESCE()` to substitute missing cost prices with 1.22 before calculating the difference between selling price and cost price.

**Note:** The 1.22 value is an assumed fallback for this exercise, not a verified actual cost.

## 6. Handling NULL with NULLIF()

Practiced `NULLIF()` to return NULL when two expressions are equal.

### A. Preventing Division by Zero

```sql
SELECT
    item_name,
    category,
    sell_price,
    cost_price,
    sell_price / NULLIF(cost_price, 1) AS profit
FROM menu_items;
```

`NULLIF(cost_price, 1)` returns NULL when the cost price equals 1.

This demonstrates how NULLIF can prevent division by zero when the comparison value is zero.

**Important correction:** For actual division-by-zero protection, the expression should be:

```sql
sell_price / NULLIF(cost_price, 0)
```

### B. Replacing Incorrect Category Values with NULL

```sql
SELECT
    item_name,
    category AS old_category,
    NULLIF(category, 'Hot Drinks') AS new_category
FROM menu_items;
```

This demonstrated how `NULLIF()` can return NULL for a specific unwanted value.

In this example, all records with the category `Hot Drinks` return NULL in the new_category column.

The original table remains unchanged.

## 7. NULL Values in Aggregate Functions

Investigated how NULL values affect aggregate calculations.

```sql
SELECT
    COUNT(*) AS total_items,
    COUNT(cost_price) AS items_with_cost_price,
    ROUND(AVG(cost_price), 2) AS avg_cost_price_excluding_null,
    ROUND(AVG(COALESCE(cost_price, 0)), 2) AS avg_cost_price_for_all_items
FROM menu_items;
```

**Key Findings:**

- `COUNT(*)` counts all 20 records.
- `COUNT(cost_price)` counts only the 15 records with recorded cost prices.
- `AVG(cost_price)` ignores NULL values.
- `AVG(COALESCE(cost_price, 0))` treats missing cost prices as zero before calculating the average.

This demonstrated that how NULL values are handled can significantly affect aggregate results.

## 8. Sorting NULL Values

Practiced controlling the position of NULL values when sorting records.

```sql
SELECT
    item_name,
    category,
    supplier_name,
    supplier_email
FROM menu_items
ORDER BY supplier_name ASC NULLS FIRST;
```

This places records with missing supplier names at the beginning of the result.

It is useful when investigating incomplete records because missing information becomes easier to identify.

## 9. Key Learning Outcomes

By completing this exercise, I learned how to:

1. Identify missing values using `IS NULL`.
2. Calculate missing-value counts using `COUNT(*)` and `COUNT(column)`.
3. Replace NULL values in query results using `COALESCE()`.
4. Use `NULLIF()` to return NULL when two expressions match.
5. Prevent division-by-zero errors using `NULLIF()`.
6. Understand how NULL values affect aggregate functions such as `AVG()` and `COUNT()`.
7. Control the position of NULL values when sorting records.
8. Understand the importance of handling missing data before performing calculations and analysis.

## 10. Conclusion

This exercise demonstrated that NULL values are an important part of real-world database management.

Missing information can affect calculations, reporting, and business decisions if it is not handled properly.

Learning `COALESCE()`, `NULLIF()`, and NULL behaviour in aggregate functions provides useful techniques for cleaning, transforming, and analysing incomplete datasets.

**Day 8 completed.**
