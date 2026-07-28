USE hr_analytics;

-- Total Employees
SELECT COUNT(*) AS TotalEmployees
FROM hr_employee_attrition_clean;

-- View first 10 rows
SELECT *
FROM hr_employee_attrition_clean
LIMIT 10;

-- Departments
SELECT DISTINCT Department
FROM hr_employee_attrition_clean;

-- Job Roles
SELECT DISTINCT JobRole
FROM hr_employee_attrition_clean;

-- Attrition values
SELECT DISTINCT Attrition
FROM hr_employee_attrition_clean;

-- Education Fields
SELECT DISTINCT EducationField
FROM hr_employee_attrition_clean;

-- Business Travel
SELECT DISTINCT BusinessTravel
FROM hr_employee_attrition_clean;

-- Marital Status
SELECT DISTINCT MaritalStatus
FROM hr_employee_attrition_clean;