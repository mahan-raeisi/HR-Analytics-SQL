SELECT
    ed.EducationLevel,
    COUNT(*) AS employees,
    SUM(CASE WHEN e.Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(100.0 * SUM(CASE WHEN e.Attrition = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 1) AS attrition_pct
FROM employee e
JOIN education_level ed
    ON e.Education = ed.EducationLevelID
GROUP BY ed.EducationLevelID, ed.EducationLevel
ORDER BY ed.EducationLevelID;


-- These are review counts, not employee counts
SELECT
    e.Department,
    s.SatisfactionLevel AS job_satisfaction,
    r.RatingLevel AS manager_rating,
    COUNT(*) AS reviews
FROM performance_rating p
JOIN employee e ON p.EmployeeID = e.EmployeeID
JOIN satisfaction_level s ON p.JobSatisfaction = s.SatisfactionID
JOIN rating_level r ON p.ManagerRating = r.RatingID
GROUP BY e.Department, s.SatisfactionID, s.SatisfactionLevel,
         r.RatingID, r.RatingLevel
ORDER BY e.Department, s.SatisfactionID, r.RatingID;


SELECT
    e.Department,
    COUNT(DISTINCT e.EmployeeID) AS employees_reviewed,
    COUNT(*) AS review_records,
    ROUND(AVG(p.SelfRating), 2) AS avg_self_rating,
    ROUND(AVG(p.ManagerRating), 2) AS avg_manager_rating
FROM employee e
JOIN performance_rating p ON e.EmployeeID = p.EmployeeID
GROUP BY e.Department
ORDER BY review_records DESC;


SELECT
    SUBSTR(p.ReviewDate, 1, 4) AS review_year,
    e.Department,
    COUNT(*) AS reviews,
    COUNT(DISTINCT p.EmployeeID) AS people_reviewed,
    ROUND(AVG(p.ManagerRating), 2) AS avg_manager_rating
FROM performance_rating p
JOIN employee e ON p.EmployeeID = e.EmployeeID
GROUP BY SUBSTR(p.ReviewDate, 1, 4), e.Department
ORDER BY review_year, e.Department;
