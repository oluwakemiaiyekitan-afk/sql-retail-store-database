-- Insert Customers
INSERT INTO Customers (FirstName, LastName, Email, Phone, Address) VALUES
('John', 'Doe', 'john.doe@email.com', '1234567890', '123 Main St'),
('Jane', 'Smith', 'jane.smith@email.com', '0987654321', '45 Oak Ave'),
('Michael', 'Brown', 'mike.brown@email.com', '5551234567', '78 Pine Rd');

-- Insert Products
INSERT INTO Products (ProductName, Category, Price, StockQuantity) VALUES
('Laptop', 'Electronics', 750.00, 20),
('Phone', 'Electronics', 500.00, 30),
('Headphones', 'Accessories', 50.00, 100),
('Desk Chair', 'Furniture', 120.00, 15),
('Notebook', 'Stationery', 3.00, 200);

-- Insert Orders
INSERT INTO Orders (CustomerID, OrderDate, Status) VALUES
(1, '2025-08-01', 'Delivered'),
(2, '2025-08-02', 'Pending'),
(3, '2025-08-03', 'Shipped');

-- Insert OrderDetails
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, TotalPrice) VALUES
(1, 1, 1, 750.00),
(1, 3, 2, 100.00),
(2, 2, 1, 500.00),
(3, 4, 1, 120.00);

-- Insert Payments
INSERT INTO Payments (OrderID, PaymentDate, Amount, PaymentMethod) VALUES
(1, '2025-08-01', 850.00, 'Credit Card'),
(2, '2025-08-02', 500.00, 'Bank Transfer');

-- Insert Shipping
INSERT INTO Shipping (OrderID, ShippingAddress, ShippingDate, DeliveryDate) VALUES
(1, '123 Main St', '2025-08-01', '2025-08-04'),
(2, '45 Oak Ave', '2025-08-02', NULL),
(3, '78 Pine Rd', '2025-08-03', '2025-08-06');
