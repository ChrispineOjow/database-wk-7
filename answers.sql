-- Question 1

SELECT
    OrderID,
    CustomerName,
    LTRIM(RTRIM(value)) AS Product
FROM
    ProductDetail
    CROSS APPLY STRING_SPLIT(Products, ',')
ORDER BY OrderID;

-- Question 2
-- Create Orders table for Customer info (removes partial dependency)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Populate Orders table with unique orders
INSERT INTO Orders (OrderID, CustomerName)
SELECT DISTINCT OrderID, CustomerName
FROM OrderDetails;

-- Create OrderProducts table for product details per order
CREATE TABLE OrderProducts (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Populate OrderProducts table
INSERT INTO OrderProducts (OrderID, Product, Quantity)
SELECT OrderID, Product, Quantity
FROM OrderDetails;
