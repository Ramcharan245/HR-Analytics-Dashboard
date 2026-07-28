USE hr_analytics;

-- ====================================================
-- Top 5 Highest Paid Employees
-- ====================================================

SELECT
    EmployeeNumber,
    JobRole,
    Department,
    MonthlyIncome,
    RANK() OVER (ORDER BY MonthlyIncome DESC) AS SalaryRank
FROM hr_employee_attrition_clean
LIMIT 5;


-- ====================================================
-- Rank Employees by Salary within each Department
-- ====================================================

SELECT
    EmployeeNumber,
    Department,
    MonthlyIncome,
    DENSE_RANK() OVER(
        PARTITION BY Department
        ORDER BY MonthlyIncome DESC
    ) AS DepartmentSalaryRank
FROM hr_employee_attrition_clean;


-- ====================================================
-- Highest Paid Employee in Each Department
-- ====================================================

WITH SalaryRank AS
(
SELECT
    EmployeeNumber,
    Department,
    JobRole,
    MonthlyIncome,
    RANK() OVER(
        PARTITION BY Department
        ORDER BY MonthlyIncome DESC
    ) AS SalaryRank
FROM hr_employee_attrition_clean
)

SELECT *
FROM SalaryRank
WHERE SalaryRank = 1;

-- ====================================================
-- Employees earning above average salary
-- ====================================================

SELECT
    EmployeeNumber,
    JobRole,
    MonthlyIncome
FROM hr_employee_attrition_clean
WHERE MonthlyIncome >
(
    SELECT AVG(MonthlyIncome)
    FROM hr_employee_attrition_clean
);


-- ====================================================
-- Average Salary by Department
-- ====================================================

SELECT
    Department,
    AVG(MonthlyIncome) AS AvgSalary
FROM hr_employee_attrition_clean
GROUP BY Department
ORDER BY AvgSalary DESC;