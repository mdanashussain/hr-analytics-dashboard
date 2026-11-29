USE hr_analytics_db;
SELECT
    COUNT(*) AS Total_Employees
FROM hr_data;
USE hr_analytics_db;
SHOW TABLES;

SELECT COUNT(*) AS Total_Employees
FROM hr_data;
SHOW COLUMNS FROM hr_data;
ALTER TABLE hr_data
CHANGE COLUMN `ï»¿Age` Age INT;
SHOW COLUMNS FROM hr_data;SELECT Age, Attrition, EmployeeNumber, MonthlyIncome
FROM hr_data
LIMIT 10;
SELECT COUNT(*) AS Total_Employees
FROM hr_data;
SELECT COUNT(*) AS Attrition_Count
FROM hr_data
WHERE Attrition = 'Yes';
SELECT COUNT(*) AS Active_Employees
FROM hr_data
WHERE Attrition = 'No';
SELECT ROUND(
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
    * 100.0 / COUNT(*), 2
) AS Attrition_Rate_Percentage
FROM hr_data;
SELECT ROUND(AVG(Age), 2) AS Average_Age
FROM hr_data;
SELECT ROUND(AVG(MonthlyIncome), 2) AS Average_Monthly_Income
FROM hr_data;
SELECT ROUND(AVG(YearsAtCompany), 2) AS Average_Years_At_Company
FROM hr_data;
SELECT Attrition, COUNT(*) AS Employee_Count
FROM hr_data
GROUP BY Attrition;
SELECT Gender, COUNT(*) AS Employee_Count
FROM hr_data
GROUP BY Gender;
SELECT
    COUNT(*) AS Total_Employees,
    SUM(Attrition = 'Yes') AS Attrition_Count,
    SUM(Attrition = 'No') AS Active_Employees,
    ROUND(AVG(Age), 2) AS Average_Age,
    ROUND(AVG(MonthlyIncome), 2) AS Average_Income,
    ROUND(AVG(YearsAtCompany), 2) AS Average_Tenure,
    ROUND(SUM(Attrition = 'Yes') * 100.0 / COUNT(*), 2) AS Attrition_Rate
FROM hr_data;
SELECT
    Department,
    COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Department;
SELECT
    Department,
    COUNT(*) AS Attrition_Count
FROM hr_data
WHERE Attrition = 'Yes'
GROUP BY Department;
SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(Attrition = 'Yes') AS Attrition_Count,
    ROUND(
        SUM(Attrition = 'Yes') * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM hr_data
GROUP BY Department
ORDER BY Attrition_Rate DESC;
SELECT
    Department,
    SUM(Attrition = 'Yes') AS Attrition,
    SUM(Attrition = 'No') AS Active
FROM hr_data
GROUP BY Department;
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56-60'
    END AS Age_Group,
    COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Age_Group
ORDER BY MIN(Age);
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56-60'
    END AS Age_Group,
    COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Age_Group
ORDER BY MIN(Age);
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56-60'
    END AS Age_Group,
    COUNT(*) AS Attrition_Count
FROM hr_data
WHERE Attrition = 'Yes'
GROUP BY Age_Group
ORDER BY MIN(Age);
SELECT
    Gender,
    COUNT(*) AS Total_Employees,
    SUM(Attrition = 'Yes') AS Attrition_Count,
    ROUND(SUM(Attrition = 'Yes') * 100.0 / COUNT(*), 2) AS Attrition_Rate
FROM hr_data
GROUP BY Gender;
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56-60'
    END AS Age_Group,
    COUNT(*) AS Total_Employees,
    SUM(Attrition = 'Yes') AS Attrition_Count,
    ROUND(SUM(Attrition = 'Yes') * 100.0 / COUNT(*), 2) AS Attrition_Rate
FROM hr_data
GROUP BY Age_Group
ORDER BY MIN(Age);
SELECT
    Attrition,
    ROUND(AVG(MonthlyIncome), 2) AS Average_Income
FROM hr_data
GROUP BY Attrition;
SELECT
    CASE
        WHEN MonthlyIncome < 3000 THEN 'Low Income'
        WHEN MonthlyIncome BETWEEN 3000 AND 7000 THEN 'Medium Income'
        ELSE 'High Income'
    END AS Salary_Group,
    COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Salary_Group;
SELECT
    CASE
        WHEN MonthlyIncome < 3000 THEN 'Low Income'
        WHEN MonthlyIncome BETWEEN 3000 AND 7000 THEN 'Medium Income'
        ELSE 'High Income'
    END AS Salary_Group,
    COUNT(*) AS Total_Employees,
    SUM(Attrition = 'Yes') AS Attrition_Count,
    ROUND(SUM(Attrition = 'Yes') * 100.0 / COUNT(*), 2) AS Attrition_Rate
FROM hr_data
GROUP BY Salary_Group;
SELECT
    JobLevel,
    COUNT(*) AS Total_Employees,
    ROUND(AVG(MonthlyIncome), 2) AS Average_Income
FROM hr_data
GROUP BY JobLevel
ORDER BY JobLevel;
SELECT
    OverTime,
    COUNT(*) AS Total_Employees,
    SUM(Attrition = 'Yes') AS Attrition_Count,
    ROUND(SUM(Attrition = 'Yes') * 100.0 / COUNT(*), 2) AS Attrition_Rate
FROM hr_data
GROUP BY OverTime;
SELECT
    JobSatisfaction,
    COUNT(*) AS Total_Employees,
    SUM(Attrition = 'Yes') AS Attrition_Count,
    ROUND(SUM(Attrition = 'Yes') * 100.0 / COUNT(*), 2) AS Attrition_Rate
FROM hr_data
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;
SELECT
    WorkLifeBalance,
    COUNT(*) AS Total_Employees,
    SUM(Attrition = 'Yes') AS Attrition_Count,
    ROUND(SUM(Attrition = 'Yes') * 100.0 / COUNT(*), 2) AS Attrition_Rate
FROM hr_data
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;
SELECT
    JobRole,
    COUNT(*) AS Total_Employees,
    SUM(Attrition = 'Yes') AS Attrition_Count,
    ROUND(SUM(Attrition = 'Yes') * 100.0 / COUNT(*), 2) AS Attrition_Rate
FROM hr_data
GROUP BY JobRole
ORDER BY Attrition_Rate DESC;
