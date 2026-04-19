CREATE DATABASE CompanyDB;
USE CompanyDB;
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    DepartmentID INT
);
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);
CREATE TABLE Salaries (
    SalaryID INT PRIMARY KEY AUTO_INCREMENT,
    EmployeeID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
SELECT * FROM Employees;
INSERT INTO Departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');

INSERT INTO Employees VALUES
(101, 'Deepi', 1),
(102, 'Ravi', 2),
(103, 'Anu', 3);

INSERT INTO Salaries (EmployeeID, Salary) VALUES
(101, 30000),
(102, 45000),
(103, 40000);

DELIMITER //

CREATE PROCEDURE GetEmployeeByID(IN emp_id INT)
BEGIN
    SELECT * 
    FROM Employees
    WHERE EmployeeID = emp_id;
END //

DELIMITER ;

CALL GetEmployeeByID(101);

CREATE VIEW EmployeeDepartmentView AS
SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
JOIN Departments d ON e.DepartmentID = d.DepartmentID;
SELECT * FROM EmployeeDepartmentView;
-- Departments
INSERT INTO Departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');

-- Employees
INSERT INTO Employees VALUES
(101, 'Deepi', 1),
(102, 'Ravi', 2),
(103, 'Anu', 3);

-- Salaries
INSERT INTO Salaries (EmployeeID, Salary) VALUES
(101, 30000),
(102, 45000),
(103, 40000);
CREATE VIEW EmployeeFullDetails AS
SELECT 
    e.EmployeeID,
    e.EmployeeName,
    d.DepartmentName,
    s.Salary
FROM Employees e
JOIN Departments d ON e.DepartmentID = d.DepartmentID
JOIN Salaries s ON e.EmployeeID = s.EmployeeID;
SELECT * FROM EmployeeFullDetails;

SELECT 
    e.EmployeeID,
    e.EmployeeName,
    d.DepartmentName,
    s.Salary
FROM Employees e
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID
LEFT JOIN Salaries s ON e.EmployeeID = s.EmployeeID;

