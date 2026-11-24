# list all DATABASES 
  SHOW DATABASES;
  
# Create a database
  CREATE DATABASE database_name;
         OR
  CREATE DATABASE IF NOT EXISTS database_name;

# Select the database:
   USE database

   SHOW CREATE TABLE employee;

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