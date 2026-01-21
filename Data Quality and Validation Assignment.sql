CREATE DATABASE IF NOT EXISTS SalesDB;

USE SalesDB;

CREATE TABLE Sales_Transactions (
    Txn_ID INT PRIMARY KEY,
    Customer_ID VARCHAR(10),
    Customer_Name VARCHAR(100),
    Product_ID VARCHAR(10),
    Quantity INT NULL,
    Txn_Amount DECIMAL(10, 2) NULL,
    Txn_Date DATE NULL,
    City VARCHAR(100)
);


INSERT INTO Sales_Transactions (Txn_ID, Customer_ID, Customer_Name, Product_ID, Quantity, Txn_Amount, Txn_Date, City) VALUES
(201, 'C101', 'Rahul Mehta', 'P11', 2, 4000.00, '2025-12-01', 'Mumbai'),
(202, 'C102', 'Anjali Rao', 'P12', 1, 1500.00, '2025-12-01', 'Bengaluru'),
(203, 'C101', 'Rahul Mehta', 'P11', 2, 4000.00, '2025-12-01', 'Mumbai'),
(204, 'C103', 'Suresh Iyer', 'P13', 3, 6000.00, '2025-12-02', 'Chennai'),
(205, 'C104', 'Neha Singh', 'P14', NULL, 2500.00, '2025-12-02', 'Delhi'),
(206, 'C105', 'N/A', 'P15', 1, NULL, '2025-12-03', 'Pune'),
(207, 'C106', 'Amit Verma', 'P16', 1, 1800.00, NULL, 'Pune'),
(208, 'C101', 'Rahul Mehta', 'P11', 2, 4000.00, '2025-12-01', 'Mumbai');

-- Question 7 : Write an SQL query on Sales_Transactions to list all duplicate keys and their counts using the business key (Customer_ID + Product_ID + Txn_Date + Txn_Amount )

SELECT
    Customer_ID,
    Product_ID,
    Txn_Date,
    Txn_Amount,
    COUNT(*) AS Duplicate_Count
FROM Sales_Transactions
GROUP BY
    Customer_ID,
    Product_ID,
    Txn_Date,
    Txn_Amount
HAVING
    COUNT(*) > 1;
    
-- Question 8 : Enforcing Referential Integrity
-- Assume the following table:

USE SalesDB;

CREATE TABLE Customers_Master (
    CustomerID VARCHAR(10) PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(100)
);

INSERT INTO Customers_Master (CustomerID, CustomerName, City) VALUES
('C101', 'Rahul Mehta', 'Mumbai'),
('C102', 'Anjali Rao', 'Bengaluru'),
('C103', 'Suresh Iyer', 'Chennai'),
('C104', 'Neha Singh', 'Delhi');

-- Identify Sales_Transactions.Customer_ID values that violate referential integrity when joined with Customers_Master and write a query to detect such violations.

SELECT
    st.Txn_ID,
    st.Customer_ID AS Violating_CustomerID,
    st.Customer_Name
FROM
    Sales_Transactions AS st
LEFT JOIN
    Customers_Master AS cm ON st.Customer_ID = cm.CustomerID
WHERE
    cm.CustomerID IS NULL;
