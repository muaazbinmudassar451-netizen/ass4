CREATE TABLE Customers (
    CustomerID INTEGER PRIMARY KEY,
    Name TEXT,
    City TEXT
);
CREATE TABLE Orders (
    OrderID INTEGER PRIMARY KEY,
    CustomerID INTEGER,
    OrderTotal INTEGER,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
INSERT INTO Customers (CustomerID, Name, City) VALUES
(1, 'Ali Khan', 'Karachi'),
(2, 'Ahmed Raza', 'Lahore'),
(3, 'Sara Malik', 'Karachi');

INSERT INTO Orders (OrderID, CustomerID, OrderTotal) VALUES
(101, 1, 15000),
(102, 1, 10000),
(103, 2, 8000),
(104, 3, 120000),
(105, 3, 15000);

SELECT 
    Customers.Name,
    SUM(Orders.OrderTotal) AS TotalLifetimeSpend,
    
    CASE
        WHEN SUM(Orders.OrderTotal) > 100000 THEN 'VIP'
        ELSE 'Regular'
    END AS CustomerStatus

FROM Customers

INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID

WHERE Customers.City = 'Karachi'

GROUP BY Customers.Name

HAVING SUM(Orders.OrderTotal) > 20000

ORDER BY TotalLifetimeSpend DESC;