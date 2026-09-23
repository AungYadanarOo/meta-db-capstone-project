DROP DATABASE IF EXISTS LittleLemonDB;
CREATE DATABASE LittleLemonDB;
USE LittleLemonDB;

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE Tables (
    table_id INT AUTO_INCREMENT PRIMARY KEY,
    table_number INT NOT NULL UNIQUE,
    seating_capacity INT NOT NULL CHECK (seating_capacity > 0)
);

CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    table_id INT NOT NULL,
    booking_date DATE NOT NULL,
    booking_time TIME NOT NULL,
    number_of_guests INT NOT NULL CHECK (number_of_guests > 0),
    booking_status VARCHAR(20) NOT NULL DEFAULT 'Confirmed',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (table_id) REFERENCES Tables(table_id)
);

CREATE TABLE MenuItems (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(6,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    order_status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES MenuItems(item_id)
);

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

DELIMITER //
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(quantity) AS MaxQuantity FROM Orders;
END //

CREATE PROCEDURE ManageBooking(
    IN p_booking_id INT,
    IN p_customer_id INT,
    IN p_table_id INT,
    IN p_booking_date DATE,
    IN p_booking_time TIME,
    IN p_number_of_guests INT
)
BEGIN
    IF EXISTS (SELECT 1 FROM Bookings WHERE booking_id = p_booking_id) THEN
        UPDATE Bookings
        SET customer_id = p_customer_id,
            table_id = p_table_id,
            booking_date = p_booking_date,
            booking_time = p_booking_time,
            number_of_guests = p_number_of_guests,
            booking_status = 'Confirmed'
        WHERE booking_id = p_booking_id;
        SELECT 'Booking updated successfully.' AS Result;
    ELSE
        INSERT INTO Bookings (customer_id, table_id, booking_date, booking_time, number_of_guests, booking_status)
        VALUES (p_customer_id, p_table_id, p_booking_date, p_booking_time, p_number_of_guests, 'Confirmed');
        SELECT 'Booking created successfully.' AS Result;
    END IF;
END //

CREATE PROCEDURE AddBooking(
    IN p_customer_id INT,
    IN p_table_id INT,
    IN p_booking_date DATE,
    IN p_booking_time TIME,
    IN p_number_of_guests INT
)
BEGIN
    INSERT INTO Bookings (customer_id, table_id, booking_date, booking_time, number_of_guests, booking_status)
    VALUES (p_customer_id, p_table_id, p_booking_date, p_booking_time, p_number_of_guests, 'Confirmed');
    SELECT 'New booking added.' AS Result;
END //

CREATE PROCEDURE UpdateBooking(
    IN p_booking_id INT,
    IN p_table_id INT,
    IN p_booking_date DATE,
    IN p_booking_time TIME,
    IN p_number_of_guests INT
)
BEGIN
    UPDATE Bookings
    SET table_id = p_table_id,
        booking_date = p_booking_date,
        booking_time = p_booking_time,
        number_of_guests = p_number_of_guests,
        booking_status = 'Updated'
    WHERE booking_id = p_booking_id;
    SELECT 'Booking updated.' AS Result;
END //

CREATE PROCEDURE CancelBooking(
    IN p_booking_id INT
)
BEGIN
    UPDATE Bookings
    SET booking_status = 'Cancelled'
    WHERE booking_id = p_booking_id;
    SELECT 'Booking cancelled.' AS Result;
END //
DELIMITER ;

CREATE INDEX idx_bookings_date ON Bookings (booking_date);
CREATE INDEX idx_orders_booking ON Orders (booking_id);
CREATE INDEX idx_orders_item ON Orders (item_id);
