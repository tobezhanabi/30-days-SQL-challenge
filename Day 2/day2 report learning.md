# Day 02: SELECT, WHERE, LIKE & Operators

## Overview
Today's exercise focuses on retrieving and filtering data from a relational database using SQL.

I worked with a loan applications dataset containing applicant information, credit scores, annual income, requested loan amounts, employment status, loan purposes, regions, and approval status.

## Learning Objectives
- Retrieve specific columns using SELECT.
- Filter records using WHERE.
- Apply comparison operators such as =, >, <.
- Combine conditions using AND and OR.
- Understand operator precedence and parentheses.
- Exclude records using NOT.
- Handle NULL values using IS NULL.
- Search for matching patterns using LIKE and ILIKE.
- Use wildcard characters % and _.

## Practical Tasks
| Task | SQL concepts |
|---|---|
| Retrieve all loan applications | SELECT |
| Find applications submitted from March | WHERE, date comparison |
| Find full-time employees earning above £60,000 | AND, comparison operators |
| Find full-time or contract employees | OR |
| Combine employment and income conditions | AND, OR, parentheses |
| Identify unapproved applications | NOT |
| Find applications awaiting approval | IS NULL |
| Find regions with seven characters | LIKE, _ |
| Find loans relating to purchases | LIKE, % |
| Search without case sensitivity | ILIKE |
| Find applicants with low credit scores and high loan requests | AND, comparison operators |
| Identify approved home improvement loans in selected regions | Multiple conditions |

## Key Concepts Learned

**SELECT and WHERE:** SELECT determines which columns to retrieve, while WHERE filters records based on specified conditions.

**AND and OR:** AND requires all conditions to be true, while OR requires at least one condition to be true.

**Operator Precedence:** AND is evaluated before OR. Parentheses help control how conditions are evaluated.

**NULL Values:** NULL represents missing or unknown information. It should be checked using IS NULL or IS NOT NULL.

**LIKE and ILIKE:** LIKE performs pattern matching, while ILIKE performs case-insensitive pattern matching in PostgreSQL.

## Key Takeaways
- SQL filtering makes it possible to retrieve relevant records from large datasets.
- Parentheses are important when combining multiple logical conditions.
- Wildcards make text searches more flexible.
- NULL values require special handling.
- Selecting only relevant columns makes query results easier to interpret.

## Tools Used
- PostgreSQL
- pgAdmin 4
- SQL

## Dataset
Loan Applications Dataset (practice dataset created for this exercise).
