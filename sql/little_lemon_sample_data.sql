USE LittleLemonDB;

INSERT INTO Customers (first_name, last_name, phone, email) VALUES
('Anna', 'Smith', '+1-555-0101', 'anna.smith@example.com'),
('Brian', 'Jones', '+1-555-0102', 'brian.jones@example.com'),
('Carmen', 'Lopez', '+1-555-0103', 'carmen.lopez@example.com'),
('Daniel', 'Brown', '+1-555-0104', 'daniel.brown@example.com'),
('Evelyn', 'Davis', '+1-555-0105', 'evelyn.davis@example.com');

INSERT INTO Tables (table_number, seating_capacity) VALUES
(1, 2),
(2, 4),
(3, 4),
(4, 6),
(5, 8),
(6, 2);

INSERT INTO Bookings (customer_id, table_id, booking_date, booking_time, number_of_guests, booking_status) VALUES
(1, 2, '2026-09-20', '18:30:00', 2, 'Confirmed'),
(2, 4, '2026-09-20', '19:00:00', 4, 'Confirmed'),
(3, 5, '2026-09-21', '20:00:00', 6, 'Confirmed'),
(4, 1, '2026-09-22', '18:00:00', 2, 'Pending'),
(5, 3, '2026-09-23', '19:30:00', 4, 'Cancelled');

INSERT INTO MenuItems (item_name, category, price) VALUES
('Greek Salad', 'Starters', 8.50),
('Tomato Soup', 'Starters', 7.00),
('Grilled Chicken', 'Main Course', 18.50),
('Beef Burger', 'Main Course', 16.00),
('Lemon Tart', 'Desserts', 6.50),
('Falafel Bowl', 'Main Course', 15.50),
('Mango Smoothie', 'Drinks', 5.00);

INSERT INTO Orders (booking_id, item_id, quantity, order_status) VALUES
(1, 1, 2, 'Served'),
(1, 3, 2, 'Served'),
(2, 4, 3, 'Preparing'),
(2, 7, 2, 'Served'),
(3, 6, 4, 'Pending'),
(3, 5, 3, 'Pending'),
(4, 2, 1, 'Pending');
