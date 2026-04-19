DDL Commands
CREATE – Create DB/Table
ALTER – Modify structure
DROP – Delete object
TRUNCATE – Remove all rows (fast)
🔹 Constraints
PRIMARY KEY – Unique, Not NULL
FOREIGN KEY – Reference another table
UNIQUE – No duplicates
NOT NULL – Must have value
CHECK – Condition (e.g., Salary > 0)
DEFAULT – Auto value
🔹 Clauses & Operators

Clauses:

WHERE (filter rows)
GROUP BY (group data)
HAVING (filter groups)
ORDER BY (sort)

Operators:

Arithmetic: + - * /
Comparison: = > < >= <=
Logical: AND OR NOT
Special: IN, BETWEEN, LIKE
🔹 Sorting & Aggregates
Sorting → ORDER BY column ASC/DESC

Aggregates:

COUNT() – rows
SUM() – total
AVG() – average
MAX() / MIN()
🔹 Joins & UNION

Joins:

INNER JOIN – matching rows
LEFT JOIN – all left + matches
RIGHT JOIN – all right + matches
FULL JOIN – all records

UNION:

Combine results (removes duplicates)
UNION ALL – keeps duplicates
🔹 Functions

Built-in:

String → UPPER(), LOWER(), CONCAT()
Date → NOW(), DATEDIFF()
Numeric → ROUND(), ABS()

User-Defined Function (UDF): reusable logic

🔹 Procedures & Views
Stored Procedure → reusable SQL block
View → virtual table (saved query)
🔹 Triggers & Transactions

Triggers: auto-run on events

BEFORE/AFTER INSERT, UPDATE, DELETE

Transactions: ensure data safety

START TRANSACTION
COMMIT (save)
ROLLBACK (undo)
SAVEPOINT
✅
