# Running the SQL files

I used SQLite for this project

## Easiest way

Download [atlas_labs_hr.sqlite](../data/atlas_labs_hr.sqlite) and open it with **DB Browser for SQLite**

Click the **Execute SQL** tab, paste a query from the [`sql`](../sql/) folder and press Run

The database already contains all five tables, so no import or Python setup is needed

## Tables

| Table | Rows |
| --- | ---: |
| `employee` | 1,470 |
| `performance_rating` | 6,709 |
| `education_level` | 5 |
| `satisfaction_level` | 5 |
| `rating_level` | 5 |

You can start by checking the row counts

```sql
SELECT COUNT(*) FROM employee;
SELECT COUNT(*) FROM performance_rating;
```

## Source files

The `data` folder also has the five original CSV files, in case you want to inspect or reload the data yourself

The SQLite database has the same records as the CSV files, with one small adjustment — review dates were converted from `M/D/YYYY` to `YYYY-MM-DD` to make date sorting work properly

You don't need to import anything to run the queries because the SQLite database is already included

If you want to build your own database from the CSVs, use **File → Import → Table from CSV** in DB Browser and give the tables these names

| File | Table |
| --- | --- |
| `Employee.csv` | `employee` |
| `PerformanceRating.csv` | `performance_rating` |
| `EducationLevel.csv` | `education_level` |
| `SatisfiedLevel.csv` | `satisfaction_level` |
| `RatingLevel.csv` | `rating_level` |

The `PerformanceRating.csv` file stores review dates in a slash-separated format, so normalize that column if you recreate the database from scratch

```sql
UPDATE performance_rating
SET ReviewDate = printf(
    '%04d-%02d-%02d',
    CAST(substr(ReviewDate, -4) AS INTEGER),
    CAST(substr(ReviewDate, 1, instr(ReviewDate, '/') - 1) AS INTEGER),
    CAST(substr(
        substr(ReviewDate, instr(ReviewDate, '/') + 1),
        1,
        instr(substr(ReviewDate, instr(ReviewDate, '/') + 1), '/') - 1
    ) AS INTEGER)
)
WHERE ReviewDate LIKE '%/%/%';
```

The files use SQLite features including window functions, so use a recent version of SQLite
