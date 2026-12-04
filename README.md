# HR Analytics with SQL

I first worked with the Atlas Labs HR dataset in Power BI and later used the same tables to practise SQL

I wanted to check the dashboard numbers myself and spend more time on joins, subqueries, CTEs and window functions, especially where employees have more than one performance review

This is a personal learning project based on DataCamp's *HR Analytics in Power BI* case study, using fictional employee data

## What I looked at

I started with headcount and attrition, then compared overtime, job roles and tenure

I also joined employee records to performance reviews and lookup tables, compared salaries against department averages and used `ROW_NUMBER()` to find the latest review per employee

| Question | What I found |
| --- | ---: |
| Total employees | 1,470 |
| Employees who left | 237 (16.1%) |
| Overtime group | 127 of 416 left (30.5%) |
| No-overtime group | 110 of 1,054 left (10.4%) |
| Sales Representatives | 33 of 83 left (39.8%) |
| Performance review records | 6,709 |
| Employees with a review | 1,280 |

The attrition rate was about 2.9 times higher for employees marked as working overtime, although that alone doesn't show that overtime caused them to leave

The review data was another interesting part of the project — 6,709 rows represent reviews for 1,280 people, so counting rows after a join would inflate employee counts

## SQL files

| File | Main focus |
| --- | --- |
| [01_data_exploration.sql](sql/01_data_exploration.sql) | Headcount, attrition and hire cohorts |
| [02_joins_and_aggregations.sql](sql/02_joins_and_aggregations.sql) | Employee and review data, lookup joins and grouped results |
| [03_subqueries_and_ctes.sql](sql/03_subqueries_and_ctes.sql) | Correlated subqueries, `HAVING`, `NOT EXISTS` and tenure groups |
| [04_window_functions.sql](sql/04_window_functions.sql) | `ROW_NUMBER()`, `DENSE_RANK()` and `LAG()` |
| [05_business_analysis.sql](sql/05_business_analysis.sql) | Overtime comparisons, review coverage and rating differences |

There are 20 queries across the five files and they use **SQLite syntax**

## Run the project

This repo includes the original five course CSV files and a ready-to-open SQLite database

The quickest way to run it is to download [`data/atlas_labs_hr.sqlite`](data/atlas_labs_hr.sqlite) and open it in **DB Browser for SQLite**

Then open the **Execute SQL** tab and run a query from any file in the [`sql/`](sql/) folder

The source CSVs haven't been changed, but `ReviewDate` was converted from `M/D/YYYY` to `YYYY-MM-DD` inside the SQLite database so the review queries sort correctly

I kept the [data model](docs/data_model.png) and some [running notes](docs/running_the_queries.md) in the `docs/` folder

## A few takeaways

- I would look more closely at workload and overtime in roles with high attrition
- I included employee counts beside percentages because small groups can give misleading rates
- For reviews, I used distinct employee counts or the latest review rather than treating all reviews as different people
- Hire year tells us when someone joined, not when they left — this dataset doesn't include confirmed departure dates

The [analysis notes](docs/findings.md) are in `docs/` as well

I used the same case study for my Power BI report, but this SQL project can be opened and run on its own
