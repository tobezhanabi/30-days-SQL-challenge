# **Day 05 – SQL Data Manipulation (INSERT, UPDATE, DELETE, TRUNCATE & DROP)**

## **Objective**

Practice SQL Data Manipulation Language (DML) and Data Definition Language (DDL) commands by managing records and database tables in a customer support and product management database.

## **Topics Covered**

### **1. INSERT**

- Insert a single record into a table.
- Insert multiple records using one INSERT statement.
- Specify columns when inserting new records.

### **2. UPDATE**

- Modify existing records using UPDATE.
- Use WHERE to target specific records.
- Update multiple columns in one statement.
- Perform bulk updates on records that meet specific conditions.
- Apply percentage-based price increases using mathematical operations and ROUND().

### **3. DELETE**

- Delete specific records using WHERE.
- Preview records before deleting them.
- Delete records that meet specified conditions.

### **4. TRUNCATE**

- Remove all records from a table while retaining its structure.
- Understand the difference between DELETE and TRUNCATE.
- Use RESTART IDENTITY to reset auto-incrementing IDs.

### **5. DROP**

- Permanently remove database tables and their structures.
- Understand the difference between DROP, TRUNCATE, and DELETE.

## **Database Tables Used**

| Table                      | Description                                                        |
| -------------------------- | ------------------------------------------------------------------ |
| `products`                 | Product information, categories, pricing and availability          |
| `support_tickets`          | Customer support tickets, priorities, statuses and assigned agents |
| `staging_daily_metrics`    | Daily website performance metrics                                  |
| `staging_user_sessions`    | Website user session information                                   |
| `legacy_ticket_categories` | Legacy support ticket categories                                   |
| `legacy_pricing_v1`        | Previous product pricing information                               |

## **Practical Exercises**

The following tasks were completed:

1. Insert three new customer support tickets.
2. Preview all unassigned open tickets and assign them to an agent.
3. Escalate non-High-priority tickets associated with Heatmap Tracker.
4. Identify and delete cancelled support tickets.
5. Truncate the `staging_daily_metrics` table.
6. Drop obsolete legacy tables.

## **SQL Skills Practiced**

- INSERT INTO
- UPDATE
- SET
- WHERE
- DELETE FROM
- TRUNCATE TABLE
- RESTART IDENTITY
- DROP TABLE
- SELECT for data verification
- Bulk data updates
- Conditional data manipulation
- Mathematical operations in SQL
- ROUND()

## **Key Learning Outcomes**

By completing this challenge, I learned how to:

1. Add new records to existing database tables.
2. Modify individual records and multiple records.
3. Apply conditional updates to large datasets.
4. Remove selected records safely.
5. Distinguish between DELETE, TRUNCATE and DROP.
6. Understand the importance of WHERE clauses when modifying or deleting data.
7. Manage obsolete database tables.

## **Tools Used**

- PostgreSQL
- pgAdmin

## **Reflection**

This exercise helped me understand how SQL is used beyond retrieving data. I practiced managing existing records, inserting new information, updating business data and removing unnecessary records.

I also learned the importance of understanding the consequences of DELETE, TRUNCATE and DROP before executing them, especially when working with production databases.

**Challenge:** Day 05 of my 4-week SQL and Excel learning challenge.
