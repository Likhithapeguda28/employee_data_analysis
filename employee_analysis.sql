create database employee;
use employee;
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Gender VARCHAR(10),
    Department VARCHAR(100),
    PositionTitle VARCHAR(100),
    Salary DECIMAL(10, 2),
    OvertimePay DECIMAL(10, 2),
    DateFirstHired DATE,
    YearFirstHired INT GENERATED ALWAYS AS (YEAR(DateFirstHired)) STORED,
    FullTime BOOLEAN,
    PartTime BOOLEAN,
    Sector VARCHAR(100)
);
INSERT INTO Employees (
    EmployeeID, Gender, Department, PositionTitle, Salary, OvertimePay,
    DateFirstHired, FullTime, PartTime, Sector
) VALUES
(101, 'Male', 'IT', 'Software Engineer', 85000.00, 5000.00, '2018-06-15', TRUE, FALSE, 'Technology'),
(102, 'Female', 'HR', 'HR Manager', 78000.00, 2000.00, '2017-04-20', TRUE, FALSE, 'Administration'),
(103, 'Male', 'Finance', 'Accountant', 72000.00, 1500.00, '2019-01-10', TRUE, FALSE, 'Operations'),
(104, 'Female', 'IT', 'Data Analyst', 68000.00, 3000.00, '2020-11-05', TRUE, FALSE, 'Technology'),
(105, 'Male', 'Marketing', 'Marketing Executive', 62000.00, 1000.00, '2021-03-18', TRUE, FALSE, 'Marketing'),
(106, 'Female', 'IT', 'Support Engineer', 54000.00, 2500.00, '2022-07-30', FALSE, TRUE, 'Technology'),
(107, 'Male', 'Finance', 'Financial Analyst', 75000.00, 1800.00, '2016-09-25', TRUE, FALSE, 'Operations'),
(108, 'Female', 'Sales', 'Sales Executive', 60000.00, 2200.00, '2020-02-12', TRUE, FALSE, 'Sales'),
(109, 'Male', 'HR', 'Recruiter', 50000.00, 1200.00, '2019-08-01', FALSE, TRUE, 'Administration'),
(110, 'Female', 'Marketing', 'Content Strategist', 58000.00, 1100.00, '2023-01-10', TRUE, FALSE, 'Marketing');
SELECT * FROM EMPLOYEES;

-- Total number of employees
SELECT COUNT(*) AS TotalEmployees 
FROM Employees;

-- Number of employees per department
SELECT Department, COUNT(*) AS EmployeeCount
 FROM Employees 
 GROUP BY Department
 ORDER BY EmployeeCount DESC;

-- Employees with salary greater than 70,000
SELECT EmployeeID, PositionTitle, Salary 
FROM Employees
 WHERE Salary > 70000
 ORDER BY Salary DESC;

-- Top 3 highest paid employees
SELECT EmployeeID, PositionTitle, Salary
 FROM Employees
 ORDER BY Salary DESC LIMIT 3;

-- Employee hiring trend by year
SELECT YEAR(DateFirstHired) AS HireYear, COUNT(*) AS Hires
FROM Employees
GROUP BY HireYear
ORDER BY HireYear;

-- Total and average overtime pay
SELECT 
  SUM(OvertimePay) AS TotalOvertime,
  AVG(OvertimePay) AS AvgOvertime
FROM Employees;

-- Overtime pay by department
SELECT Department, SUM(OvertimePay) AS DepartmentOvertime
FROM Employees
GROUP BY Department
ORDER BY DepartmentOvertime DESC;

-- Gender distribution in the company
SELECT Gender, COUNT(*) AS GenderCount
FROM Employees
GROUP BY Gender;

-- Full-time vs Part-time employee counts
SELECT 
  SUM(CASE WHEN FullTime = TRUE THEN 1 ELSE 0 END) AS FullTimeEmployees,
  SUM(CASE WHEN PartTime = TRUE THEN 1 ELSE 0 END) AS PartTimeEmployees
FROM Employees;

-- Highest paying department (based on average salary)
SELECT Department, AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY Department
ORDER BY AvgSalary DESC
LIMIT 1;

-- Average total compensation (Salary + Overtime)
SELECT AVG(Salary + OvertimePay) AS AvgTotalCompensation
FROM Employees;

-- Employees earning more than their department's average
SELECT e.EmployeeID, e.PositionTitle, e.Department, e.Salary
FROM Employees e
WHERE e.Salary > (
    SELECT AVG(Salary)
    FROM Employees
    WHERE Department = e.Department
);

-- Tag employees as Full-Time or Part-Time
SELECT 
  EmployeeID,
  PositionTitle,
  CASE
    WHEN FullTime = TRUE THEN 'Full-Time'
    WHEN PartTime = TRUE THEN 'Part-Time'
    ELSE 'Other'
  END AS EmploymentType
FROM Employees;


