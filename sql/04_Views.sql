USE hr_analytics;

-- ===============================================
-- VIEW 1
-- Employee Attrition Summary
-- ===============================================

CREATE VIEW vw_attrition_summary AS

SELECT

Department,

COUNT(*) AS TotalEmployees,

SUM(
CASE
WHEN Attrition='Yes'
THEN 1
ELSE 0
END
) AS EmployeesLeft,


ROUND(

SUM(
CASE
WHEN Attrition='Yes'
THEN 1
ELSE 0
END
)

*100.0/

COUNT(*)

,2

) AS AttritionRate

FROM hr_employee_attrition_clean

GROUP BY Department;


-- ===============================================
-- VIEW 2
-- Salary Summary Summary
-- ===============================================

CREATE VIEW vw_salary_summary AS

SELECT

Department,

AVG(MonthlyIncome) AverageSalary,

MAX(MonthlyIncome) HighestSalary,

MIN(MonthlyIncome) LowestSalary

FROM hr_employee_attrition_clean

GROUP BY Department;

-- ===============================================
-- VIEW 3
-- Overtime Analysis
-- ===============================================

CREATE VIEW vw_overtime_analysis AS

SELECT

OverTime,

COUNT(*) TotalEmployees,

SUM(
CASE
WHEN Attrition='Yes'
THEN 1
ELSE 0
END
) EmployeesLeft,

ROUND(

SUM(
CASE
WHEN Attrition='Yes'
THEN 1
ELSE 0
END
)

*100/

COUNT(*)

,2

) AttritionRate

FROM hr_employee_attrition_clean

GROUP BY OverTime;


-- ===============================================
-- VIEW 4
-- Job Role Summary
-- ===============================================

CREATE VIEW vw_jobrole_summary AS

SELECT

JobRole,

COUNT(*) TotalEmployees,

AVG(MonthlyIncome) AverageSalary,

ROUND(

SUM(
CASE
WHEN Attrition='Yes'
THEN 1
ELSE 0
END
)

*100/

COUNT(*)

,2

) AttritionRate

FROM hr_employee_attrition_clean

GROUP BY JobRole;





