# **Day 06 – SQL Primary Keys, Foreign Keys & Constraints**

## **Objective**

Today's challenge focused on understanding how to create database tables with **PRIMARY KEY, FOREIGN KEY, and other SQL constraints** to maintain data accuracy, consistency, and relationships between tables.

The exercise involved designing a payment database schema for a fictional payment company called **NovaPay**.

## **Database Schema**

Created three tables:

### **1.&#x20;**`novapay_merchants`

Stores merchant information.

Key columns:

- `merchant_id` – Primary key with automatic numbering using `SERIAL`.
- `merchant_name` – Merchant's name; cannot be NULL.
- `contact_email` – Must be unique and cannot be NULL.
- `category` – Restricted to approved categories using `CHECK`.
- `monthly_volume_limit` – Must be greater than zero.
- `onboarded_date` – Defaults to the current date.
- `is_active` – Defaults to TRUE.

### **2.&#x20;**`novapay_transactions`

Stores payment transaction records.

Key columns:

- `transaction_id` – Primary key.
- `merchant_id` – Foreign key referencing `novapay_merchants`.
- `amount` – Must be greater than zero.
- `currency` – Defaults to GBP and accepts only GBP, EUR, or USD.
- `status` – Restricted to pending, completed, failed, or refunded.
- `created_at` – Defaults to the current timestamp.

The foreign key uses `ON DELETE CASCADE`, meaning deleting a merchant automatically deletes its associated transactions.

### **3.&#x20;**`novapay_employees`

Stores employee information.

Key columns:

- `employee_id` – Primary key.
- `full_name` – Cannot be NULL.
- `email` – Must be unique.
- `department` – Restricted to approved departments.
- `role_level` – Restricted to approved job levels.
- `salary` – Must fall between £25,000 and £250,000.
- `start_date` – Defaults to the current date.
- `is_active` – Defaults to TRUE.

## **SQL Concepts Practiced**

| Concept            | Purpose                                                     |
| ------------------ | ----------------------------------------------------------- |
| PRIMARY KEY        | Uniquely identifies each record                             |
| FOREIGN KEY        | Connects related tables                                     |
| NOT NULL           | Prevents empty values                                       |
| UNIQUE             | Prevents duplicate values                                   |
| CHECK              | Restricts values based on conditions                        |
| DEFAULT            | Automatically supplies a value                              |
| SERIAL             | Automatically generates sequential IDs                      |
| REFERENCES         | Defines a relationship between tables                       |
| ON DELETE CASCADE  | Deletes related records when a referenced record is deleted |
| ALTER TABLE        | Modifies an existing table                                  |
| information_schema | Inspects database constraints                               |

## **Practical Exercises**

I practised:

1. Creating tables with primary keys and appropriate constraints.
2. Establishing relationships between merchants and transactions.
3. Inserting valid merchant, transaction, and employee records.
4. Testing UNIQUE constraints with duplicate email addresses.
5. Testing CHECK constraints with invalid merchant categories and negative transaction amounts.
6. Testing FOREIGN KEY constraints with a merchant ID that does not exist.
7. Inspecting table constraints using `information_schema.table_constraints`.
8. Testing `ON DELETE CASCADE` by deleting a merchant and checking its associated transactions.
9. Adding a composite UNIQUE constraint on `merchant_id` and `currency` using `ALTER TABLE`.

## **Key Takeaways**

- Primary keys uniquely identify records in a table.
- Foreign keys establish relationships between tables.
- Constraints help prevent invalid or inconsistent data from entering a database.
- `CHECK` constraints allow specific rules to be enforced directly at database level.
- `ON DELETE CASCADE` helps manage related records automatically.
- Composite UNIQUE constraints can prevent duplicate combinations of values.

## **Tools Used**

- PostgreSQL
- pgAdmin

## **Reflection**

Today's exercise helped me understand that database design is not just about creating tables and storing information. It is also about establishing rules that protect data integrity.

I learned how primary keys, foreign keys, and constraints work together to maintain reliable relationships between database tables.

**Day 06 completed – Primary Keys, Foreign Keys & Constraints.**
