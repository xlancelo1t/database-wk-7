---  SQL query to transform table into 1NF

-- Transform into 1NF
SELECT 101 AS OrderID, 'John Doe' AS CustomerName, 'Laptop' AS Product
UNION ALL
SELECT 101, 'John Doe', 'Mouse'
UNION ALL
SELECT 102, 'Jane Smith', 'Tablet'
UNION ALL
SELECT 102, 'Jane Smith', 'Keyboard'
UNION ALL
SELECT 102, 'Jane Smith', 'Mouse'
UNION ALL
SELECT 103, 'Emily Clark', 'Phone';


-- Original table structure (for reference)
-- | OrderID | CustomerName | Products          |
-- |---------|--------------|-------------------|
-- | 101     | John Doe     | Laptop, Mouse     |
-- | 102     | Jane Smith   | Tablet, Keyboard, Mouse |
-- | 103     | Emily Clark  | Phone             |
-- In 1NF, each product is represented in its own row.
-- Resulting table structure in 1NF
-- | OrderID | CustomerName | Product  |
-- |---------|--------------|----------|
-- | 101     | John Doe     | Laptop   |
-- | 101     | John Doe     | Mouse    |
-- | 102     | Jane Smith   | Tablet   |
-- | 102     | Jane Smith   | Keyboard |
-- | 102     | Jane Smith   | Mouse    |
-- | 103     | Emily Clark  | Phone    |
-- Each cell contains atomic values, satisfying the 1NF requirement.

--- Achieving 2NF (Second Normal Form)
-- Assuming the table is already in 1NF

-- Original table structure (for reference)
-- | OrderID | CustomerName | Product  | Quantity |
-- |---------|--------------|----------|----------|
-- | 101     | John Doe     | Laptop   | 2        |
-- | 101     | John Doe     | Mouse    | 1        |
-- | 102     | Jane Smith   | Tablet   | 3        |
-- | 102     | Jane Smith   | Keyboard | 1        |
-- | 102     | Jane Smith   | Mouse    | 2        |
-- | 103     | Emily Clark  | Phone    | 1        |
-- In 2NF, we remove partial dependencies. 
-- We create separate tables for Orders and Products. 

-- Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);
INSERT INTO Orders (OrderID, CustomerName) VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- OrderDetails table
CREATE TABLE OrderDetails (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO OrderDetails (OrderID, Product, Quantity) VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);
