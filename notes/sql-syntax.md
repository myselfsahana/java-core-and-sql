# list all DATABASES 
  SHOW DATABASES;
  
# Create a database
  CREATE DATABASE database_name;
         OR
  CREATE DATABASE IF NOT EXISTS database_name;

# Select the database:
   USE database

# To see all tables in Database

   SHOW TABLES;
   SHOW TABLES FROM practice;   

# CREATE TABLE syntax

Basic:

CREATE TABLE table_name (column_name1  DATATYPE,
                         column_name2  DATATYPE,
                         column_name3  DATATYPE);

## Constraints

| Constraint | What it does | Example |
|---|---|---|
| PRIMARY KEY | Unique ID for each row; can't be NULL or repeat. Only one per table | `emp_id INT PRIMARY KEY` |
| NOT NULL | Value is required, can't be empty | `name VARCHAR(50) NOT NULL` |
| UNIQUE | No duplicates allowed (NULL allowed). Many per table | `email VARCHAR(100) UNIQUE` |
| DEFAULT | Uses this value if none is given | `status VARCHAR(10) DEFAULT 'Active'` |
| CHECK | Allows only values that meet a condition | `salary DECIMAL(10,2) CHECK (salary > 0)` |
| FOREIGN KEY | Links to another table's primary key | `FOREIGN KEY (dept_id) REFERENCES department(dept_id)` |
| AUTO_INCREMENT | MySQL fills 1, 2, 3... automatically (used with PRIMARY KEY) | `emp_id INT PRIMARY KEY AUTO_INCREMENT` |

### Combining constraints
`email VARCHAR(100) NOT NULL UNIQUE` → required and no duplicates

### PRIMARY KEY vs UNIQUE
| PRIMARY KEY | UNIQUE |
|---|---|
| No NULL allowed | NULL allowed |
| Only one per table | Many per table |

## Data Types (Basic)

| If the data is... | Use | Example |
|---|---|---|
| Whole number | `INT` | 1, 25, 1000 |
| Text | `VARCHAR(n)` | 'Amit' → `VARCHAR(50)` |
| Money / decimals | `DECIMAL(10,2)` | 65000.50 |
| Date | `DATE` | '2023-02-05' |
| Long text | `TEXT` | big description |

**Easy rule:**
- Can do maths with it? → `INT` or `DECIMAL`
- Word or sentence? → `VARCHAR`
- Date? → `DATE`

**Notes:**
- `INT` → no length needed
- `VARCHAR` → length needed, e.g. `VARCHAR(50)`
  

# Store data in Table

INSERT INTO table_name VALUES
(value1, value2, ...),
(value1, value2, ...);


# ALTER TABLE syntax (adding a foreign key)

ALTER TABLE child_table
ADD FOREIGN KEY (column_name) REFERENCES parent_table(column_name);

# Syntax for OR condition

SELECT * FROM table_name
WHERE condition1 OR condition2;

## Dates

- Format: `'YYYY-MM-DD'` (always in single quotes)
- Example: `'2021-01-01'` = 1 January 2021

### Date range

**Option 1: BETWEEN** (includes both start and end)
```sql
SELECT * FROM table_name
WHERE column BETWEEN 'start_date' AND 'end_date';
```

**Option 2: Comparison operators**
```sql
SELECT * FROM table_name
WHERE column >= 'start_date' AND column <= 'end_date';
```

Both give the same result.

## NULL (no value)

- NULL = no value at all (works for numbers, text, dates)
- `0` is a number, `''` is empty text, NULL is nothing

### Check for NULL
```sql
SELECT * FROM table_name
WHERE column_name IS NULL;
```

### Check for NOT NULL
```sql
SELECT * FROM table_name
WHERE column_name IS NOT NULL;
```

### ⚠️ Common mistake
| Query | Result |
|---|---|
| `WHERE column = NULL` | ❌ Always 0 rows (no error) |
| `WHERE column IS NULL` | ✅ Correct |


## LIMIT (only first N rows)

```sql
SELECT * FROM table_name
ORDER BY column DESC
LIMIT number;
```

- LIMIT always goes at the **end**
- Use with ORDER BY to get "top N" (e.g. top 3 salaries)

### Order of keywords
```
SELECT → FROM → WHERE → ORDER BY → LIMIT
```

## Range: include vs exclude

| Want | Use |
|---|---|
| Include both ends | `BETWEEN 50000 AND 70000` or `>= 50000 AND <= 70000` |
| Exclude both ends | `> 50000 AND < 70000` |
| Include only start | `>= 50000 AND < 70000` |

- BETWEEN works for numbers (no quotes) and dates (with quotes)

## DISTINCT (remove duplicates)

```sql
SELECT DISTINCT column_name FROM table_name;
```

- DISTINCT goes right after SELECT
- Shows each value only once
- NULL is also shown once (counted as a value in DISTINCT)

## Ties in top-N
- `LIMIT 3` may cut off rows with the same value
- Add a tie-breaker: `ORDER BY salary DESC, name ASC`

## GROUP BY

**GROUP BY = make groups. COUNT/SUM/AVG = calculate for each group.**

Example: "How many employees in each department?"
1. Put same dept_id together (GROUP BY)
2. Count each group (COUNT)

```
1    → Amit, Priya, Anil   → 3
2    → Arjun, Kavya        → 2
3    → Sneha, Rahul        → 2
4    → Ankita, Ravi        → 2
NULL → Divya               → 1
```

### Syntax
```sql
SELECT group_column, FUNCTION(column)
FROM table_name
GROUP BY group_column;
```

### Aggregate functions
| Function | Calculates |
|---|---|
| `COUNT(*)` | Number of rows |
| `SUM(column)` | Total |
| `AVG(column)` | Average |
| `MAX(column)` | Highest |
| `MIN(column)` | Lowest |

### Rules
1. SELECT can have only: the grouped column + aggregate functions
    - ✅ `SELECT dept_id, COUNT(*) ... GROUP BY dept_id`
    - ❌ `SELECT dept_id, name ... GROUP BY dept_id` (many names per group)
2. One group = one row in result
3. NULL forms its own group
4. WHERE filters rows **before** grouping
5. HAVING filters groups **after** grouping (e.g. `HAVING COUNT(*) > 2`)
6. Can sort by result: `ORDER BY COUNT(*) DESC`

### Order of keywords
```
SELECT → FROM → WHERE → GROUP BY → HAVING → ORDER BY → LIMIT
```

### Without vs with GROUP BY
| Query | Result |
|---|---|
| `SELECT COUNT(*) FROM employee;` | 1 row → total count |
| `SELECT dept_id, COUNT(*) FROM employee GROUP BY dept_id;` | 1 row per department |