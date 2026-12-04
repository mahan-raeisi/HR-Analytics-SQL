-- Started with the numbers from the Power BI overview
SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'No' THEN 1 ELSE 0 END) AS active_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
          / NULLIF(COUNT(*), 0), 1) AS attrition_pct
FROM employee;


SELECT
    OverTime,
    COUNT(*) AS employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 1) AS attrition_pct
FROM employee
GROUP BY OverTime
ORDER BY attrition_pct DESC;


SELECT
    Department,
    JobRole,
    COUNT(*) AS employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 1) AS attrition_pct
FROM employee
GROUP BY Department, JobRole
HAVING COUNT(*) >= 20
ORDER BY attrition_pct DESC;


-- This is the hire cohort, not the year they left
SELECT
    SUBSTR(HireDate, 1, 4) AS hire_year,
    COUNT(*) AS employees_hired,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 1) AS cohort_attrition_pct
FROM employee
GROUP BY SUBSTR(HireDate, 1, 4)
ORDER BY hire_year;
