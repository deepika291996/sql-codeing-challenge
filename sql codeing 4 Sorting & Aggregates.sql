/*SQL Question 1: ORDER BY & LIMIT */

CREATE DATABASE ECommerceDB;
USE ECommerceDB;
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2)
);
INSERT INTO Products VALUES
(1, 'Laptop', 80000),
(2, 'Mobile', 30000),
(3, 'Tablet', 20000),
(4, 'Headphones', 5000),
(5, 'Smartwatch', 15000);

/* SQL Question 2: Aggregate Functions  */
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    ProductID INT,
    Amount DECIMAL(10,2),
    SaleDate DATE
);
INSERT INTO Sales VALUES
(1, 1, 80000, '2024-01-01'),
(2, 2, 30000, '2024-01-02'),
(3, 3, 20000, '2024-01-03'),
(4, 2, 30000, '2024-01-04'),
(5, 1, 80000, '2024-01-05');

/* SQL Question 3: GROUP BY & HAVING */
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(50)
);
INSERT INTO Employees VALUES
(1,'A','IT'), (2,'B','IT'), (3,'C','IT'), (4,'D','IT'),
(5,'E','IT'), (6,'F','IT'), (7,'G','IT'), (8,'H','IT'),
(9,'I','IT'), (10,'J','IT'), (11,'K','IT'),

(12,'L','HR'), (13,'M','HR'), (14,'N','HR'),

(15,'O','Sales'), (16,'P','Sales'), (17,'Q','Sales'),
(18,'R','Sales'), (19,'S','Sales');

SELECT * FROM Products
ORDER BY Price DESC
LIMIT 3;

SELECT COUNT(*), SUM(Amount), AVG(Amount), MAX(Amount), MIN(Amount)
FROM Sales;

SELECT Department, COUNT(*)
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 10;