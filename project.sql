CREATE TABLE orders (
    OrderID INTEGER PRIMARY KEY,
    OrderDate TEXT,
    City TEXT,
    TotalAmount INTEGER
);

INSERT INTO orders (OrderID, OrderDate, City, TotalAmount) VALUES
(1, '2024-01-12', 'Lahore', 500),
(2, '2024-02-15', 'Karachi', 700),
(3, '2024-03-20', 'Islamabad', 300),
(4, '2024-04-10', 'Lahore', 450),
(5, '2024-05-05', 'Karachi', 600);

SELECT City, SUM(TotalAmount) AS TotalRevenue
FROM orders
GROUP BY City
ORDER BY TotalRevenue DESC;