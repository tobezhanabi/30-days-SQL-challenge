# Day 09 – SQL Data Report
## Topic: Text, String and Numeric Manipulation Functions

### 1. Overview
Day 9 focused on using SQL text, string and numeric manipulation functions to clean inconsistent data, extract meaningful information from text fields, standardize records and perform numerical calculations.

The exercise used a City Road Maintenance Audit dataset containing 25 road repair records across four council districts.

### 2. Dataset Overview

**Table:** `raw_road_repairs`

**Total Records:** 25

**Key Columns:**
- `repair_id`
- `road_name`
- `district`
- `repair_type`
- `contractor_name`
- `contractor_email`
- `repair_ref`
- `estimated_cost`
- `actual_cost`
- `length_metres`
- `completion_pct`

The dataset was deliberately designed with inconsistent capitalization, leading and trailing spaces, mixed email casing and numerical values with excessive decimal places.

### 3. SQL Functions Practised

| Function | Purpose |
|---|---|
| UPPER() | Converts text to uppercase. |
| LOWER() | Converts text to lowercase. |
| INITCAP() | Converts the first letter of each word to uppercase. |
| TRIM() | Removes leading and trailing spaces. |
| LENGTH() | Counts the number of characters in a string. |
| SUBSTRING() | Extracts specific characters from a string. |
| REPLACE() | Replaces specified text with another value. |
| CONCAT() | Combines multiple strings into one. |
| ROUND() | Rounds numerical values to a specified decimal place. |

### 4. Practical Activities Performed

**A. Text Standardization**
- Used `UPPER()` to convert road names to uppercase.
- Used `LOWER()` to convert road names to lowercase.
- Used `INITCAP()` to standardize road names and contractor names into proper case.

**B. Removing Unwanted Spaces**
- Applied `TRIM()` to remove leading and trailing spaces from road names and contractor names.
- Used `LENGTH()` to compare original and trimmed string lengths.
- Calculated the difference between original and trimmed lengths to identify unwanted spaces.
- Used `LIKE` to filter road names beginning or ending with spaces.

**C. Extracting Information Using SUBSTRING()**
- Extracted the three-character city code from `repair_ref`.
- Extracted the four-character repair identifier.
- Extracted the repair urgency character from the reference code.

**D. Replacing Text**
- Practised `REPLACE()` to standardize contractor email domains.
- Replaced uppercase email domain text with lowercase equivalents.

**E. Combining Text with CONCAT()**
- Combined cleaned road names, city codes and districts into a single location description.
- Created a derived column called `location_road`.

**F. Numeric Manipulation with ROUND()**
- Calculated cost variance by subtracting estimated cost from actual cost.
- Rounded cost variance to two decimal places.
- Calculated percentage cost variance.
- Rounded percentage variance to two decimal places for easier reporting.

### 5. Data Quality Observations

The original dataset contained several data-quality issues:

- Inconsistent capitalization in road names.
- Leading and trailing spaces in road names.
- Inconsistent capitalization in district names.
- Contractor names with unwanted spaces and inconsistent casing.
- Contractor email addresses with inconsistent capitalization.
- Estimated and actual costs containing excessive decimal precision.

These issues demonstrated why text standardization and numerical formatting are important before performing data analysis.

### 6. Analytical Results

The SQL queries demonstrated how to:

- Standardize inconsistent text without modifying the original table.
- Identify unwanted spaces using string-length comparisons.
- Extract useful information from structured reference codes.
- Generate readable location descriptions by combining multiple columns.
- Calculate financial differences between estimated and actual repair costs.
- Express cost differences as percentages.

### 7. Skills Demonstrated

- SQL string manipulation.
- Data cleaning and standardization.
- Text extraction using SUBSTRING().
- Pattern matching using LIKE.
- Combining strings using CONCAT().
- Replacing text using REPLACE().
- Numerical calculations using ROUND().
- Calculating cost variance and percentage variance.
- Creating derived columns for reporting.

### 8. Conclusion

Day 9 improved my ability to manipulate text and numerical data using SQL.

I learned how to transform inconsistent text, remove unwanted spaces, extract useful information from reference codes, combine multiple fields and perform financial calculations.

**Key takeaway:** SQL manipulation functions help transform raw, inconsistent data into structured and meaningful information that is easier to analyse and report.
