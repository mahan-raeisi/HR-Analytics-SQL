-- Salary compared with the average in that employee's department
SELECT
    e.Department,
    COUNT(*) AS employees_above_average,
    ROUND(AVG(e.Salary), 0) AS avg_salary_of_group
FROM employee e
WHERE e.Salary > (
    SELECT AVG(other.Salary)
    FROM employee other
    WHERE other.Department = e.Department
)
GROUP BY e.Department
ORDER BY employees_above_average DESC;


SELECT
    JobRole,
    COUNT(*) AS employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 1) AS attrition_pct
FROM employee
GROUP BY JobRole
HAVING COUNT(*) >= 20
   AND 1.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
       / NULLIF(COUNT(*), 0) > (
           SELECT 1.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
                  / NULLIF(COUNT(*), 0)
           FROM employee
       )
ORDER BY attrition_pct DESC;


SELECT
    e.Department,
    COUNT(*) AS employees_without_review
FROM employee e
WHERE NOT EXISTS (
    SELECT 1
    FROM performance_rating p
    WHERE p.EmployeeID = e.EmployeeID
)
GROUP BY e.Department
ORDER BY employees_without_review DESC;


WITH tenure AS (
    SELECT
        Attrition,
        CASE
            WHEN YearsAtCompany <= 2 THEN '0-2 years'
            WHEN YearsAtCompany <= 5 THEN '3-5 years'
            WHEN YearsAtCompany <= 10 THEN '6-10 years'
            ELSE '11+ years'
        END AS tenure_group
    FROM employee
)
SELECT
    tenure_group,
    COUNT(*) AS employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 1) AS attrition_pct
FROM tenure
GROUP BY tenure_group
ORDER BY CASE tenure_group
    WHEN '0-2 years' THEN 1
    WHEN '3-5 years' THEN 2
    WHEN '6-10 years' THEN 3
    ELSE 4
END;
