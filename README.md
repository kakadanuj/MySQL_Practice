# MySQL Practice

SQL practice files from the MySQL phase of my Python Full Stack Development internship at Streamline Tech, Pune.

Each file covers one group of topics. Every file is written to be run from top to bottom: it creates the practice database and the tables it needs, so any file can be run on its own. Statements that cause an error on purpose are commented out, with the error code, so you can try them one at a time.

## Files

| File                                   | Topics                                                                                                                          |
|----------------------------------------|---------------------------------------------------------------------------------------------------------------------------------|
| `01-Database_and_Tables.sql`           | Databases, tables, data types (INT, VARCHAR, CHAR, DECIMAL), INSERT, SELECT, DESCRIBE                                           |
| `02-Constraints.sql`                   | PRIMARY KEY, AUTO_INCREMENT, NOT NULL, UNIQUE, CHECK, DEFAULT, FOREIGN KEY, DELETE, TRUNCATE, DROP                              |
| `03-Aggregates_and_Clauses.sql`        | COUNT, SUM, AVG, MIN, MAX, WHERE, ORDER BY, GROUP BY, HAVING, LIMIT, OFFSET, DISTINCT, BETWEEN, IN, LIKE, UNION, UPDATE, DELETE |
| `04-Joins.sql`                         | INNER, LEFT, RIGHT, FULL OUTER (with UNION), CROSS and SELF joins, multiple joins                                               |
| `05-Transactions_and_Privileges.sql`   | START TRANSACTION, COMMIT, ROLLBACK, SAVEPOINT, CREATE USER, GRANT, REVOKE                                                      |
| `06-Alter_Views_Indexes_Case.sql`      | ALTER TABLE, RENAME TABLE, views, indexes, CASE                                                                                 |
| `Internship_Applications_Practice.sql` | A small practice table: CREATE, INSERT, SELECT, GROUP BY                                                                        |

## How to run

MySQL Command Line Client:

```
mysql -u root -p < 02-Constraints.sql
```

or, inside the client:

```
source 02-Constraints.sql;
```

MySQL Workbench: open the file and click the lightning button to run it.

Tested on MySQL 8.0. All data is made up.

## Errors I practiced

| Error | Meaning                                                        | Where                             |
|-------|----------------------------------------------------------------|-----------------------------------|
| 1062  | Duplicate entry for a PRIMARY KEY or UNIQUE value              | `02-Constraints.sql`              |
| 1406  | Data too long for the column                                   | `01-Database_and_Tables.sql`      |
| 1364  | A NOT NULL column has no value and no default                  | `02-Constraints.sql`              |
| 1452  | Foreign key constraint fails because the parent row is missing | `02-Constraints.sql`              |
| 3819  | CHECK constraint is violated                                   | `02-Constraints.sql`              |
| 1292  | Incorrect date value                                           | `06-Alter_Views_Indexes_Case.sql` |

## Notes

- Files drop and recreate only the practice tables in the `mysql_practice` database (and `internship_applications` for the last file). They do not touch other databases.
- `05-Transactions_and_Privileges.sql` creates a user with the placeholder password `your_password_here` and removes it at the end. Use a strong password in real projects and never commit real passwords.
- These are personal learning notes and practice code, not company code.

## What's next

Django and React.
