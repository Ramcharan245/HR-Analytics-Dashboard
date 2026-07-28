USE hr_analytics;

-- ====================================================
-- BUSINESS QUESTION 1
-- What is the overall employee attrition rate?
-- ====================================================

SELECT
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    ROUND(
        SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)
        *100.0/COUNT(*),
        2
    ) AS AttritionRate
FROM hr_employee_attrition_clean;


-- ====================================================
-- BUSINESS QUESTION 2
-- Which department has the highest attrition?
-- ====================================================

SELECT
    Department,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    ROUND(
        SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)
        *100.0/COUNT(*),
        2
    ) AS AttritionRate
FROM hr_employee_attrition_clean
GROUP BY Department
ORDER BY AttritionRate DESC;

-- ====================================================
-- BUSINESS QUESTION 3
-- Which Job Role has the highest attrition rate?
-- ====================================================

SELECT
    JobRole,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS AttritionRate
FROM hr_employee_attrition_clean
GROUP BY JobRole
ORDER BY AttritionRate DESC;

-- ====================================================
-- BUSINESS QUESTION 4
-- Which Education Field has the highest attrition rate?
-- ====================================================

SELECT
    EducationField,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS AttritionRate
FROM hr_employee_attrition_clean
GROUP BY EducationField
ORDER BY AttritionRate DESC;


-- ====================================================
-- BUSINESS QUESTION 5
-- Does Business Travel affect employee attrition?
-- ====================================================

SELECT
    BusinessTravel,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS AttritionRate
FROM hr_employee_attrition_clean
GROUP BY BusinessTravel
ORDER BY AttritionRate DESC;


-- ====================================================
-- BUSINESS QUESTION 6
-- Does Gender affect employee attrition?
-- ====================================================

SELECT
    Gender,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS AttritionRate
FROM hr_employee_attrition_clean
GROUP BY Gender
ORDER BY AttritionRate DESC;

-- ====================================================
-- BUSINESS QUESTION 7
-- Does Marital Status affect employee attrition?
-- ====================================================

SELECT
    MaritalStatus,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS AttritionRate
FROM hr_employee_attrition_clean
GROUP BY MaritalStatus
ORDER BY AttritionRate DESC;

-- ====================================================
-- BUSINESS QUESTION 8
-- Does Overtime increase employee attrition?
-- ====================================================

SELECT
    OverTime,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS AttritionRate
FROM hr_employee_attrition_clean
GROUP BY OverTime
ORDER BY AttritionRate DESC;


-- ====================================================
-- BUSINESS QUESTION 9
-- Does Job Satisfaction affect employee attrition?
-- ====================================================

SELECT
    JobSatisfaction,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS AttritionRate
FROM hr_employee_attrition_clean
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;


-- ====================================================
-- BUSINESS QUESTION 10
-- Does Monthly Income affect employee attrition?
-- ====================================================

SELECT
    CASE
        WHEN MonthlyIncome < 3000 THEN '< $3K'
        WHEN MonthlyIncome BETWEEN 3000 AND 5999 THEN '$3K-$6K'
        WHEN MonthlyIncome BETWEEN 6000 AND 9999 THEN '$6K-$10K'
        ELSE '$10K+'
    END AS IncomeGroup,

    COUNT(*) AS TotalEmployees,

    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,

    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        *100.0/COUNT(*),
        2
    ) AS AttritionRate

FROM hr_employee_attrition_clean

GROUP BY IncomeGroup

ORDER BY AttritionRate DESC;