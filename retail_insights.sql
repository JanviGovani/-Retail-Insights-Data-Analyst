
DROP TABLE IF EXISTS orderitems;
DROP TABLE IF EXISTS SalesTransactions;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Categories;

-- 1. Create Categories Table
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL
);

-- 2. Create Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    CategoryID INT,
    Price DECIMAL(10, 2),
    StockCount INT CHECK (StockCount >= 0), -- Data Integrity: No negative stock
    ExpiryDate DATE,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

-- 3. Create SalesTransactions Table
CREATE TABLE SalesTransactions (
    TransactionID INT PRIMARY KEY,
    ProductID INT,
    SaleDate DATE,
    Quantity INT,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Insert Categories
INSERT INTO Categories (CategoryID, CategoryName) VALUES 
(1, 'Dairy'), (2, 'Produce'), (3, 'Bakery'), (4, 'Beverages');

-- Insert Products 
-- Note: Some dates set to near '2026-04-09' to test logic
INSERT INTO Products (ProductID, ProductName, CategoryID, Price, StockCount, ExpiryDate) VALUES 
(101, 'Organic Milk', 1, 3.50, 60, '2026-04-12'), -- Expiring soon, High stock
(102, 'Greek Yogurt', 1, 5.00, 20, '2026-05-20'), 
(103, 'Fresh Spinach', 2, 2.00, 100, '2026-04-11'), -- Expiring soon, High stock
(104, 'Dead Stock Apple', 2, 0.50, 10, '2026-06-01'), -- No sales yet
(105, 'Sourdough Bread', 3, 4.50, 15, '2026-04-10'),
(106, 'Energy Drink', 4, 2.50, 200, '2027-01-01');

-- Insert Sales Transactions (Simulating last month and current activity)
INSERT INTO SalesTransactions (TransactionID, ProductID, SaleDate, Quantity, TotalAmount) VALUES 
(501, 101, '2026-04-01', 2, 7.00),
(502, 102, '2026-03-15', 1, 5.00),
(503, 105, '2026-04-05', 4, 18.00),
(504, 106, '2026-03-20', 10, 25.00);

-- REPORT 1: Expiring Soon (High Stock + Expiry within 7 days)
SELECT 
    ProductName, 
    StockCount, 
    ExpiryDate 
FROM Products
WHERE ExpiryDate BETWEEN '2026-04-09' AND '2026-04-16' -- Current date to 7 days out
  AND StockCount > 50;

  -- REPORT 2: Dead Stock (Products with zero sales since March 1st)
SELECT p.ProductName, p.StockCount 
FROM Products p 
LEFT JOIN SalesTransactions s ON p.ProductID = s.ProductID AND s.SaleDate > '2026-03-01' 
WHERE s.TransactionID IS NULL;

-- REPORT 3: Total Revenue per Category
SELECT c.CategoryName, SUM(s.TotalAmount) AS TotalRevenue 
FROM SalesTransactions s 
JOIN Products p ON s.ProductID = p.ProductID 
JOIN Categories c ON p.CategoryID = c.CategoryID 
GROUP BY c.CategoryName 
ORDER BY TotalRevenue DESC;