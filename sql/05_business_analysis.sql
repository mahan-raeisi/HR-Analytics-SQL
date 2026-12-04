-- I wanted to see whether the overtime difference also shows up within departments
SELECT
    Department,
    OverTime,
    COUNT(*) AS employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 1) AS attrition_pct
FROM employee
GROUP BY Department, OverTime
HAVING COUNT(*) >= 15
ORDER BY Department, OverTime;


SELECT
    JobRole,
    OverTime,
    COUNT(*) AS employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 1) AS attrition_pct
FROM employee
GROUP BY JobRole, OverTime
HAVING COUNT(*) >= 20
ORDER BY JobRole, OverTime;


-- DISTINCT prevents reviews from multiplying the employee count
SELECT
    e.Department,
    COUNT(*) AS total_employees,
    COUNT(r.EmployeeID) AS employees_with_review,
    COUNT(*) - COUNT(r.EmployeeID) AS employees_without_review,
    ROUND(100.0 * COUNT(r.EmployeeID) / NULLIF(COUNT(*), 0), 1) AS review_coverage_pct
FROM employee e
LEFT JOIN (
    SELECT DISTINCT EmployeeID
    FROM performance_rating
) r ON r.EmployeeID = e.EmployeeID
GROUP BY e.Department
ORDER BY review_coverage_pct;


WITH ranked_reviews AS (
    SELECT
        EmployeeID,
        SelfRating,
        ManagerRating,
        ROW_NUMBER() OVER (
            PARTITION BY EmployeeID
            ORDER BY ReviewDate DESC, PerformanceID DESC
        ) AS rn
    FROM performance_rating
)
SELECT
    e.JobRole,
    COUNT(*) AS employees_with_reviews,
    ROUND(AVG(r.SelfRating), 2) AS avg_self_rating,
    ROUND(AVG(r.ManagerRating), 2) AS avg_manager_rating,
    ROUND(AVG(r.SelfRating - r.ManagerRating), 2) AS avg_difference
FROM ranked_reviews r
JOIN employee e ON e.EmployeeID = r.EmployeeID
WHERE r.rn = 1
GROUP BY e.JobRole
HAVING COUNT(*) >= 20
ORDER BY avg_difference DESC;
