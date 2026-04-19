/*SQL Question 1: String Functions */
-- Convert names to UPPERCASE
SELECT UPPER(EmployeeName) AS Upper_Name
FROM Employees;

-- Convert names to lowercase
SELECT LOWER(EmployeeName) AS Lower_Name
FROM Employees;

-- Get first 3 characters of name
SELECT SUBSTRING(EmployeeName, 1, 3) AS Short_Name
FROM Employees;

-- Combine First Name and Last Name
SELECT CONCAT(FirstName, ' ', LastName) AS Full_Name
FROM Employees;

/*SQL Question 2: Date Functions */
-- Get current year
SELECT YEAR(NOW()) AS Current_Year;

-- Calculate tenure in days
SELECT EmployeeName,
       DATEDIFF(NOW(), JoiningDate) AS Tenure_Days
FROM Employees;

-- Calculate tenure in years
SELECT EmployeeName,
       YEAR(NOW()) - YEAR(JoiningDate) AS Tenure_Years
FROM Employees;
SELECT EmployeeName,
       DATEDIFF(NOW(), JoiningDate) / 365 AS Tenure_Years
FROM Employees;

/*SQL Question 3: User-Defined Function (UDF) */
-- Create function
DELIMITER $$

CREATE FUNCTION GetFullName(fname VARCHAR(50), lname VARCHAR(50))
RETURNS VARCHAR(101)
DETERMINISTIC
BEGIN
    RETURN CONCAT(fname, ' ', lname);
END $$

DELIMITER ;

SELECT GetFullName('John', 'Doe') AS Full_Name;
