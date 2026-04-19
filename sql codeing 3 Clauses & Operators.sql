/*SQL Question 1: DISTINCT & WHERE*/
CREATE DATABASE UniversityDB;
USE UniversityDB;
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    DepartmentName VARCHAR(50),
    Course VARCHAR(50),
    GPA DECIMAL(3,2),
    Email VARCHAR(100)
);
INSERT INTO Students VALUES
(1, 'Arun', 'Computer Science', 'BCA', 8.5, 'arun@gmail.com'),
(2, 'Priya', 'Commerce', 'BCom', 7.2, NULL),
(3, 'Karthik', 'Science', 'BSc', 9.1, 'karthik@gmail.com'),
(4, 'Divya', 'Computer Science', 'BCA', 6.8, NULL),
(5, 'Ravi', 'Science', 'BSc', 7.5, 'ravi@gmail.com'),
(6, 'Meena', 'Commerce', 'BCom', 8.0, 'meena@gmail.com');

/*SQL Question 2: IS NULL & NOT NULL*/
SELECT DISTINCT DepartmentName FROM Students;
SELECT * FROM Students WHERE Email IS NULL;
SELECT * FROM Students WHERE Email IS NOT NULL;

/*SQL Question 3: IN, BETWEEN, NOT BETWEEN */

SELECT *
FROM Students
WHERE Course IN ('BCA', 'BSc', 'BCom');

SELECT *
FROM Students
WHERE GPA BETWEEN 7.0 AND 9.0;

SELECT *
FROM Students
WHERE GPA NOT BETWEEN 7.0 AND 9.0;