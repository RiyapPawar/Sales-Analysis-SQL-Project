CREATE DATABASE SalesAnalysis;
USE SalesAnalysis
CREATE TABLE Customers (
CustomerID INT PRIMARY KEY,
CustomerName VARCHAR(100),
City VARCHAR(50),
JoinDate date
);
CREATE TABLE Products(
ProductID INT PRIMARY KEY,
ProdcutName VARCHAR(100),
Category VARCHAR(50),
Price DECIMAL(10,2)
);
CREATE TABLE Orders (
OrderID INT PRIMARY KEY,
CustomerID INT,
OrderDate DATE,
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID)
);
CREATE TABLE OrderDetails (
OrderID INT,
ProductID INT,
Quantity INT,
FOREIGN KEY (OrderID)
REFERENCES Orders(OrderID),
FOREIGN KEY (ProductID)
REFERENCES Products(ProductID)
);
INSERT INTO customers VALUES 
(1, 'Disha','Pune','2024-01-10'),
(2, 'Amit','Mumbai','2024-02-15'),
(3, 'Sneha','Delhi','2024-03-01'),
(4, 'Rahul','Banglore','2024-03-10'),
(5, 'Priya','Pune','2024-04-05');

INSERT INTO Products VALUES
(101,'Laptop','Electronics',60000),
(102,'Mouse','Electronics',500),
(103,'Keyboard','Electronics',1200),
(104,'Headphones','Accessories',2500),
(105,'Monitor','Electronics',12000);

INSERT INTO Orders VALUES
(1001,1,'2024-05-01'),
(1002,2,'2024-05-02'),
(1003,3,'2024-05-03'),
(1004,4,'2024-05-10'),
(1005,5,'2024-05-12');
INSERT INTO Orderdetails VAlUES
(1001,101,1),
(1001,102,2),
(1002,105,1),
(1003,103,1),
(1004,104,2),
(1005,101,1),
(1005,102,3);
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;
SELECT
      SUM(OD.Quantity * P.Price) AS TotalRevenue
FROM orderdetails OD
JOIN Products P  
ON OD.ProductID = P.ProductID; 
SELECT 
       P.ProductName,
      SUM(OD.Quantity) AS QuantitySold
FROM OrderDetails OD
JOIN Products P 
ON OD.ProductID = P.ProductID
GROUP BY P.ProductName
ORDER BY QuantitySold DESC;
SELECT * from Products;
SHOW COLUMNS FROM Products;
ALTER TABLE Products
RENAME COLUMN ProdcutName to ProductName;
SELECT 
       P.ProductName,
      SUM(OD.Quantity) AS QuantitySold
FROM OrderDetails OD
JOIN Products P 
ON OD.ProductID = P.ProductID
GROUP BY P.ProductName
ORDER BY QuantitySold DESC;

SELECT
C.CustomerName,
SUM(OD.Quantity * P.Price) AS AmountSpent
FROM Customers C 
JOIN Orders O 
ON C.CustomerID = O.CustomerID
JOIN  orderdetails OD
ON O.OrderID = OD.OrderID
JOIN products P 
ON OD.ProductID = P.ProductID
GROUP BY C.CustomerName
ORDER BY AmountSpent DESC;

SELECT 
C.CustomerName,
SUM(OD.Quantity * P.Price) AS AmountSpent,
RANK() Over(
     ORDER BY SUM(OD.Quantity * P.Price) DESC
) AS CustomerRank 
FROM Customers C 
JOIN Orders O 
ON C.CustomerID = O.CustomerID
JOIN Orderdetails OD
ON O.OrderID = OD.OrderID
JOIN Products P 
ON OD.ProductID = P.ProductID
GROUP BY C.CustomerName;

CREATE view MonthlySales AS
SELECT 
MONTH(O.OrderDate) AS MonthNO,
SUM(OD. Quantity * P.Price) AS Revenue
FROM Orders O 
JOIN OrderDetails OD 
ON O.OrderID = OD.OrderID
JOIN Products P 
ON OD.ProductID = P.ProductID
GROUP BY MONTH(O.OrderDate);
SELECT  * FROM MonthlySales;
SELECT ProductName
FROM Products
WHERE ProductID NOT IN 
(
SELECT ProductID 
FROM OrderDetails
);

SELECT 
CustomerID,
COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY CustomerID
HAVING COUNT(OrderID) > 1;
SELECT * FROM monthlysales;






  












