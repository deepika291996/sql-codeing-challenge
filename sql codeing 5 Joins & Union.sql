CREATE DATABASE UniversityDB;
USE UniversityDB;
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50)
);
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50)
);
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);
INSERT INTO Students VALUES
(1, 'Amit'),
(2, 'Priya'),
(3, 'Rahul'),
(4, 'Sneha');
INSERT INTO Courses VALUES
(101, 'Math'),
(102, 'Science'),
(103, 'English');
INSERT INTO Enrollments VALUES
(1, 1, 101),
(2, 2, 102),
(3, 3, 101);
SELECT s.StudentName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID;
SELECT s.StudentName, e.CourseID
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID;
SELECT s.StudentName, e.CourseID
FROM Students s
RIGHT JOIN Enrollments e ON s.StudentID = e.StudentID;
CREATE TABLE CurrentEmployees (
    EmployeeName VARCHAR(50)
);

CREATE TABLE PastEmployees (
    EmployeeName VARCHAR(50)
);

INSERT INTO CurrentEmployees VALUES ('John'), ('Alice'), ('Bob');
INSERT INTO PastEmployees VALUES ('Bob'), ('David');

SELECT EmployeeName FROM CurrentEmployees
UNION
SELECT EmployeeName FROM PastEmployees;
SELECT EmployeeName FROM CurrentEmployees
UNION ALL
SELECT EmployeeName FROM PastEmployees;