CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name TEXT
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    Item TEXT,
    Amount REAL,
    CustomerID INT
);
INSERT INTO Customers (CustomerID, Name) VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie');

INSERT INTO Orders (OrderID, Item, Amount, CustomerID) VALUES
(101, 'Laptop', 1200, 1),
(102, 'Mouse', 50, 2),
(103, 'Keyboard', 150, 1),
(104, 'Monitor', 300, 99);
SELECT Customers.Name, Orders.Item, Orders.Amount
FROM Customers
INNER JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

SELECT Customers.Name, Orders.Item, Orders.Amount
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

SELECT Customers.Name, Orders.Item, Orders.Amount
FROM Customers
RIGHT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

SELECT Customers.Name, Orders.Item, Orders.Amount
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID

UNION

SELECT Customers.Name, Orders.Item, Orders.Amount
FROM Orders
LEFT JOIN Customers ON Customers.CustomerID = Orders.CustomerID
WHERE Customers.CustomerID IS NULL;