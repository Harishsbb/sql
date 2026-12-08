# sql-practice-and-projects

A collection of SQL practice scripts covering core SQL concepts with sample tables, data, and beginner-friendly queries.

## Topics Covered

| File | Topic |
| --- | --- |
| `01_basic_operations.sql` | Creating tables, `INSERT`, `SELECT`, `UPDATE`, `DELETE` |
| `02_filtering.sql` | `WHERE`, `AND`, `OR`, `NOT`, `BETWEEN`, `IN`, `LIKE`, `IS NULL` |
| `03_sorting_and_distinct.sql` | `DISTINCT`, `ORDER BY` (`ASC`/`DESC`), `LIMIT` |
| `04_aggregate_functions.sql` | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX` |
| `05_grouping.sql` | `GROUP BY`, `HAVING`, combining `WHERE` and `ORDER BY` |
| `06_joins.sql` | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN` |
| `07_subqueries.sql` | Subqueries in `WHERE`, `IN`, `NOT IN`, and `FROM` |
| `08_constraints.sql` | `PRIMARY KEY`, `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`, `FOREIGN KEY` |

## How to Run

Each `.sql` file is self-contained with its own sample tables and data, so you can run any file on its own.

### Using MySQL

```bash
mysql -u your_username -p your_database < 01_basic_operations.sql
```

### Using SQLite

```bash
sqlite3 practice.db < 01_basic_operations.sql
```

(If you want to enforce foreign keys in SQLite when running `08_constraints.sql`, run `PRAGMA foreign_keys = ON;` first.)

### Using an Online Playground

You can also copy and paste any file into an online SQL tool such as DB Fiddle or SQLite Online and click Run.
