-- A person can have more than one review, so I kept just the latest
WITH latest_review AS (
    SELECT
        EmployeeID,
        ReviewDate,
        SelfRating,
        ManagerRating,
        ROW_NUMBER() OVER (
            PARTITION BY EmployeeID
            ORDER BY ReviewDate DESC, PerformanceID DESC
        ) AS review_no
    FROM performance_rating
)
SELECT
    e.Department,
    COUNT(*) AS people_with_reviews,
    ROUND(AVG(p.SelfRating), 2) AS avg_self_rating,
    ROUND(AVG(p.ManagerRating), 2) AS avg_manager_rating
FROM latest_review p
JOIN employee e ON e.EmployeeID = p.EmployeeID
WHERE p.review_no = 1
GROUP BY e.Department
ORDER BY people_with_reviews DESC;


WITH annual_reviews AS (
    SELECT
        e.Department,
        SUBSTR(p.ReviewDate, 1, 4) AS review_year,
        COUNT(*) AS review_count,
        ROUND(AVG(p.ManagerRating), 2) AS avg_rating
    FROM performance_rating p
    JOIN employee e ON e.EmployeeID = p.EmployeeID
    GROUP BY e.Department, SUBSTR(p.ReviewDate, 1, 4)
)
SELECT
    Department,
    review_year,
    review_count,
    avg_rating,
    LAG(avg_rating) OVER (
        PARTITION BY Department ORDER BY review_year
    ) AS previous_year,
    ROUND(avg_rating - LAG(avg_rating) OVER (
        PARTITION BY Department ORDER BY review_year
    ), 2) AS change_from_previous_year
FROM annual_reviews
ORDER BY Department, review_year;


WITH role_attrition AS (
    SELECT
        JobRole,
        COUNT(*) AS employees,
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
        ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
            / NULLIF(COUNT(*), 0), 1) AS attrition_pct
    FROM employee
    GROUP BY JobRole
    HAVING COUNT(*) >= 20
)
SELECT
    DENSE_RANK() OVER (ORDER BY attrition_pct DESC) AS rank_by_attrition,
    JobRole,
    employees,
    employees_left,
    attrition_pct
FROM role_attrition
ORDER BY rank_by_attrition, JobRole;


-- Salary ranking is at the job-role level, not an individual salary list
WITH role_salary AS (
    SELECT
        Department,
        JobRole,
        COUNT(*) AS employees,
        ROUND(AVG(Salary), 0) AS avg_salary
    FROM employee
    GROUP BY Department, JobRole
    HAVING COUNT(*) >= 10
)
SELECT
    Department,
    JobRole,
    employees,
    avg_salary,
    DENSE_RANK() OVER (
        PARTITION BY Department ORDER BY avg_salary DESC
    ) AS salary_rank_in_department
FROM role_salary
ORDER BY Department, salary_rank_in_department;
