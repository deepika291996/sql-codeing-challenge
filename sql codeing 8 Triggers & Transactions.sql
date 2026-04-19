CREATE TABLE Order_History (
    OrderID INT,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),
    DeletedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
USE CompanyDB;
DELIMITER $$

CREATE TRIGGER before_order_delete
BEFORE DELETE ON Orders
FOR EACH ROW
BEGIN
    INSERT INTO Order_History (OrderID, CustomerID, OrderDate, Amount)
    VALUES (OLD.OrderID, OLD.CustomerID, OLD.OrderDate, OLD.Amount);
END$$

DELIMITER ;
CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    AccountName VARCHAR(50),
    Balance DECIMAL(10,2)
);
INSERT INTO Orders VALUES
(101, 1, '2024-01-10', 5000),
(102, 2, '2024-02-15', 7000),
(103, 3, '2024-03-20', 6000);
INSERT INTO Accounts VALUES
(1, 'Alice', 10000),
(2, 'Bob', 8000);

DELIMITER $$

CREATE TRIGGER before_order_delete
BEFORE DELETE ON Orders
FOR EACH ROW
BEGIN
    INSERT INTO Order_History (OrderID, CustomerID, OrderDate, Amount)
    VALUES (OLD.OrderID, OLD.CustomerID, OLD.OrderDate, OLD.Amount);
END$$

DELIMITER ;
SHOW TABLES;
INSERT INTO Orders VALUES (101, 1, '2024-01-10', 5000);

DELETE FROM Orders WHERE OrderID = 101;

SELECT * FROM Order_History;

GRANT SELECT, INSERT ON CompanyDB.* TO 'junior_analyst'@'localhost';
REVOKE INSERT ON CompanyDB.* FROM 'junior_analyst'@'localhost';


CREATE USER 'junior_analyst'@'localhost' IDENTIFIED BY '1234';
SELECT User, Host FROM mysql.user WHERE User = 'junior_analyst';

CREATE USER 'junior_analyst'@'localhost' IDENTIFIED BY 'password123';
SHOW GRANTS FOR 'junior_analyst'@'localhost';
GRANT SELECT, INSERT ON CompanyDB.* TO 'junior_analyst'@'localhost';
REVOKE INSERT ON CompanyDB.* FROM 'junior_analyst'@'localhost';
START TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 1000
WHERE AccountID = 1;

SAVEPOINT step1;

UPDATE Accounts
SET Balance = Balance + 1000
WHERE AccountID = 2;

COMMIT;


