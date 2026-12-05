CREATE DATABASE IF NOT EXISTS LittleLemonDB;
USE LittleLemonDB;

-- Retain the repository's existing relational model. These definitions also
-- let the migration run in a fresh database.
CREATE TABLE IF NOT EXISTS Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Tables (
    table_id INT AUTO_INCREMENT PRIMARY KEY,
    table_number INT NOT NULL UNIQUE,
    seating_capacity INT NOT NULL CHECK (seating_capacity > 0)
);

CREATE TABLE IF NOT EXISTS Bookings (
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

CREATE TABLE IF NOT EXISTS MenuItems (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(6,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE IF NOT EXISTS Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    order_status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES MenuItems(item_id)
);

DELIMITER //
DROP PROCEDURE IF EXISTS MigrateCapstoneColumns//
CREATE PROCEDURE MigrateCapstoneColumns()
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Customers'
          AND COLUMN_NAME = 'CustomerID'
    ) THEN
        ALTER TABLE Customers ADD COLUMN CustomerID INT NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Customers'
          AND COLUMN_NAME = 'FullName'
    ) THEN
        ALTER TABLE Customers ADD COLUMN FullName VARCHAR(201) NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Customers'
          AND COLUMN_NAME = 'ContactNumber'
    ) THEN
        ALTER TABLE Customers ADD COLUMN ContactNumber VARCHAR(20) NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'MenuItems'
          AND COLUMN_NAME = 'MenuItemsID'
    ) THEN
        ALTER TABLE MenuItems ADD COLUMN MenuItemsID INT NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'MenuItems'
          AND COLUMN_NAME = 'CourseName'
    ) THEN
        ALTER TABLE MenuItems ADD COLUMN CourseName VARCHAR(100) NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'MenuItems'
          AND COLUMN_NAME = 'StarterName'
    ) THEN
        ALTER TABLE MenuItems ADD COLUMN StarterName VARCHAR(100) NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'MenuItems'
          AND COLUMN_NAME = 'DesertName'
    ) THEN
        ALTER TABLE MenuItems ADD COLUMN DesertName VARCHAR(100) NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'MenuItems'
          AND COLUMN_NAME = 'DrinkName'
    ) THEN
        ALTER TABLE MenuItems ADD COLUMN DrinkName VARCHAR(100) NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Bookings'
          AND COLUMN_NAME = 'BookingID'
    ) THEN
        ALTER TABLE Bookings ADD COLUMN BookingID INT NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Bookings'
          AND COLUMN_NAME = 'BookingDate'
    ) THEN
        ALTER TABLE Bookings ADD COLUMN BookingDate DATE NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Bookings'
          AND COLUMN_NAME = 'CustomerID'
    ) THEN
        ALTER TABLE Bookings ADD COLUMN CustomerID INT NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Bookings'
          AND COLUMN_NAME = 'TableNumber'
    ) THEN
        ALTER TABLE Bookings ADD COLUMN TableNumber INT NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Orders'
          AND COLUMN_NAME = 'OrderID'
    ) THEN
        ALTER TABLE Orders ADD COLUMN OrderID INT NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Orders'
          AND COLUMN_NAME = 'OrderDate'
    ) THEN
        ALTER TABLE Orders ADD COLUMN OrderDate DATE NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Orders'
          AND COLUMN_NAME = 'TotalCost'
    ) THEN
        ALTER TABLE Orders ADD COLUMN TotalCost DECIMAL(10,2) NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Orders'
          AND COLUMN_NAME = 'CustomerID'
    ) THEN
        ALTER TABLE Orders ADD COLUMN CustomerID INT NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Orders'
          AND COLUMN_NAME = 'MenuID'
    ) THEN
        ALTER TABLE Orders ADD COLUMN MenuID INT NULL;
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.STATISTICS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'MenuItems'
          AND INDEX_NAME = 'uq_menuitems_menuitemsid'
    ) THEN
        ALTER TABLE MenuItems
            ADD UNIQUE KEY uq_menuitems_menuitemsid (MenuItemsID);
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.STATISTICS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Customers'
          AND INDEX_NAME = 'uq_customers_customerid'
    ) THEN
        ALTER TABLE Customers
            ADD UNIQUE KEY uq_customers_customerid (CustomerID);
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.STATISTICS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Bookings'
          AND INDEX_NAME = 'uq_bookings_bookingid'
    ) THEN
        ALTER TABLE Bookings
            ADD UNIQUE KEY uq_bookings_bookingid (BookingID);
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.STATISTICS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Orders'
          AND INDEX_NAME = 'uq_orders_orderid'
    ) THEN
        ALTER TABLE Orders
            ADD UNIQUE KEY uq_orders_orderid (OrderID);
    END IF;
END//
DELIMITER ;

CALL MigrateCapstoneColumns();
DROP PROCEDURE MigrateCapstoneColumns;

UPDATE Customers
SET CustomerID = customer_id,
    FullName = CONCAT(first_name, ' ', last_name),
    ContactNumber = phone
WHERE CustomerID IS NULL OR FullName IS NULL OR ContactNumber IS NULL;

UPDATE MenuItems
SET MenuItemsID = item_id
WHERE MenuItemsID IS NULL;

UPDATE MenuItems
SET CourseName = CASE
        WHEN category IN ('Main Course', 'Main Courses') THEN item_name
        ELSE CourseName
    END,
    StarterName = CASE
        WHEN category = 'Starters' THEN item_name
        ELSE StarterName
    END,
    DesertName = CASE
        WHEN category = 'Desserts' THEN item_name
        ELSE DesertName
    END,
    DrinkName = CASE
        WHEN category = 'Drinks' THEN item_name
        ELSE DrinkName
    END
WHERE CourseName IS NULL
   OR StarterName IS NULL
   OR DesertName IS NULL
   OR DrinkName IS NULL;

CREATE TABLE IF NOT EXISTS Menus (
    MenuID INT PRIMARY KEY,
    MenuItemsID INT NOT NULL,
    MenuName VARCHAR(100) NOT NULL,
    Cuisine VARCHAR(100) NOT NULL,
    CONSTRAINT fk_menus_menuitems
        FOREIGN KEY (MenuItemsID) REFERENCES MenuItems(MenuItemsID)
);

INSERT INTO Customers
    (customer_id, CustomerID, first_name, last_name, phone, email, FullName, ContactNumber)
VALUES
    (1, 1, 'Anna', 'Smith', '+1-555-0101', 'anna.smith@example.com', 'Anna Smith', '+1-555-0101'),
    (2, 2, 'Brian', 'Jones', '+1-555-0102', 'brian.jones@example.com', 'Brian Jones', '+1-555-0102'),
    (3, 3, 'Carmen', 'Lopez', '+1-555-0103', 'carmen.lopez@example.com', 'Carmen Lopez', '+1-555-0103'),
    (4, 4, 'Daniel', 'Brown', '+1-555-0104', 'daniel.brown@example.com', 'Daniel Brown', '+1-555-0104'),
    (5, 5, 'Evelyn', 'Davis', '+1-555-0105', 'evelyn.davis@example.com', 'Evelyn Davis', '+1-555-0105')
ON DUPLICATE KEY UPDATE
    CustomerID = VALUES(CustomerID),
    first_name = VALUES(first_name),
    last_name = VALUES(last_name),
    phone = VALUES(phone),
    FullName = VALUES(FullName),
    ContactNumber = VALUES(ContactNumber);

INSERT INTO Tables (table_id, table_number, seating_capacity)
VALUES
    (1, 1, 2), (2, 2, 4), (3, 3, 4),
    (4, 4, 6), (5, 5, 8), (6, 6, 2)
ON DUPLICATE KEY UPDATE
    table_number = VALUES(table_number),
    seating_capacity = VALUES(seating_capacity);

INSERT INTO MenuItems
    (item_id, MenuItemsID, item_name, category, price,
     CourseName, StarterName, DesertName, DrinkName)
VALUES
    (101, 101, 'Greek salad', 'Greek', 65.00, 'Greek salad', 'Olives', 'Greek yoghurt', 'Athens White wine'),
    (102, 102, 'Bean soup', 'Italian', 75.00, 'Bean soup', 'Flatbread', 'Ice cream', 'Corfu Red Wine'),
    (103, 103, 'Falafel', 'Turkish', 55.00, 'Falafel', 'Hummus', 'Cheesecake', 'Turkish Coffee'),
    (104, 104, 'Pizza', 'Italian', 45.00, 'Pizza', 'Tomato bread', 'Lemon Tart', 'Italian Red Wine'),
    (105, 105, 'Kabasa', 'Middle Eastern', 40.00, 'Kabasa', 'Minestrone', 'Baklava', 'Mint Tea')
ON DUPLICATE KEY UPDATE
    item_name = VALUES(item_name),
    category = VALUES(category),
    price = VALUES(price),
    CourseName = VALUES(CourseName),
    StarterName = VALUES(StarterName),
    DesertName = VALUES(DesertName),
    DrinkName = VALUES(DrinkName);

INSERT IGNORE INTO Menus (MenuID, MenuItemsID, MenuName, Cuisine)
SELECT MenuItemsID, MenuItemsID, CONCAT('Menu ', MenuItemsID), category
FROM MenuItems;

INSERT INTO Menus (MenuID, MenuItemsID, MenuName, Cuisine)
VALUES
    (101, 101, 'Greek Menu', 'Greek'),
    (102, 102, 'Italian Menu', 'Italian'),
    (103, 103, 'Turkish Menu', 'Turkish'),
    (104, 104, 'Italian Menu', 'Italian'),
    (105, 105, 'Middle Eastern Menu', 'Middle Eastern')
ON DUPLICATE KEY UPDATE
    MenuItemsID = VALUES(MenuItemsID),
    MenuName = VALUES(MenuName),
    Cuisine = VALUES(Cuisine);

INSERT INTO Bookings
    (booking_id, BookingID, customer_id, CustomerID, table_id,
     booking_date, BookingDate, booking_time, number_of_guests,
     booking_status, TableNumber)
VALUES
    (9001, 9001, 1, 1, 1, '2022-10-10', '2022-10-10',
     '18:00:00', 2, 'Confirmed', 1),
    (9002, 9002, 2, 2, 2, '2022-10-11', '2022-10-11',
     '18:00:00', 2, 'Confirmed', 2),
    (9003, 9003, 3, 3, 3, '2022-10-12', '2022-10-12',
     '18:00:00', 2, 'Confirmed', 3),
    (9004, 9004, 4, 4, 4, '2022-10-13', '2022-10-13',
     '18:00:00', 2, 'Confirmed', 4),
    (9005, 9005, 5, 5, 5, '2022-10-14', '2022-10-14',
     '18:00:00', 2, 'Confirmed', 5)
ON DUPLICATE KEY UPDATE
    BookingID = VALUES(BookingID),
    customer_id = VALUES(customer_id),
    CustomerID = VALUES(CustomerID),
    table_id = VALUES(table_id),
    booking_date = VALUES(booking_date),
    BookingDate = VALUES(BookingDate),
    booking_time = VALUES(booking_time),
    number_of_guests = VALUES(number_of_guests),
    booking_status = VALUES(booking_status),
    TableNumber = VALUES(TableNumber);

UPDATE Bookings b
JOIN Tables t ON t.table_id = b.table_id
SET b.TableNumber = t.table_number
WHERE b.TableNumber IS NULL;

UPDATE Bookings
SET BookingID = booking_id,
    BookingDate = booking_date,
    CustomerID = customer_id
WHERE BookingID IS NULL OR BookingDate IS NULL OR CustomerID IS NULL;

UPDATE Orders o
JOIN Bookings b ON b.booking_id = o.booking_id
JOIN MenuItems mi ON mi.item_id = o.item_id
JOIN Menus m ON m.MenuItemsID = mi.MenuItemsID
SET o.OrderDate = b.booking_date,
    o.OrderID = o.order_id,
    o.TotalCost = o.quantity * mi.price,
    o.CustomerID = b.customer_id,
    o.MenuID = m.MenuID
WHERE o.OrderDate IS NULL
   OR o.OrderID IS NULL
   OR o.TotalCost IS NULL
   OR o.CustomerID IS NULL
   OR o.MenuID IS NULL;

ALTER TABLE Customers
    MODIFY COLUMN CustomerID INT NOT NULL,
    MODIFY COLUMN FullName VARCHAR(201) NOT NULL,
    MODIFY COLUMN ContactNumber VARCHAR(20) NOT NULL;
ALTER TABLE MenuItems
    MODIFY COLUMN MenuItemsID INT NOT NULL,
    MODIFY COLUMN price DECIMAL(10,2) NOT NULL;
ALTER TABLE Bookings
    MODIFY COLUMN BookingID INT NOT NULL,
    MODIFY COLUMN BookingDate DATE NOT NULL,
    MODIFY COLUMN CustomerID INT NOT NULL,
    MODIFY COLUMN TableNumber INT NOT NULL;
ALTER TABLE Orders
    MODIFY COLUMN OrderID INT NOT NULL,
    MODIFY COLUMN OrderDate DATE NOT NULL,
    MODIFY COLUMN TotalCost DECIMAL(10,2) NOT NULL,
    MODIFY COLUMN CustomerID INT NOT NULL,
    MODIFY COLUMN MenuID INT NOT NULL;

DELIMITER //
DROP PROCEDURE IF EXISTS AddCapstoneOrderForeignKeys//
CREATE PROCEDURE AddCapstoneOrderForeignKeys()
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS
        WHERE CONSTRAINT_SCHEMA = DATABASE()
          AND TABLE_NAME = 'Bookings'
          AND CONSTRAINT_NAME = 'fk_bookings_capstone_customer'
    ) THEN
        ALTER TABLE Bookings
            ADD CONSTRAINT fk_bookings_capstone_customer
            FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID);
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS
        WHERE CONSTRAINT_SCHEMA = DATABASE()
          AND TABLE_NAME = 'Orders'
          AND CONSTRAINT_NAME = 'fk_orders_customer'
    ) THEN
        ALTER TABLE Orders
            ADD CONSTRAINT fk_orders_customer
            FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID);
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS
        WHERE CONSTRAINT_SCHEMA = DATABASE()
          AND TABLE_NAME = 'Orders'
          AND CONSTRAINT_NAME = 'fk_orders_menu'
    ) THEN
        ALTER TABLE Orders
            ADD CONSTRAINT fk_orders_menu
            FOREIGN KEY (MenuID) REFERENCES Menus(MenuID);
    END IF;
END//
DELIMITER ;

CALL AddCapstoneOrderForeignKeys();
DROP PROCEDURE AddCapstoneOrderForeignKeys;

INSERT INTO Orders
    (order_id, OrderID, booking_id, item_id, quantity, order_status,
     OrderDate, TotalCost, CustomerID, MenuID)
VALUES
    (9001, 9001, 9001, 101, 3, 'Served', '2022-10-10', 75.00, 1, 101),
    (9002, 9002, 9002, 102, 5, 'Served', '2022-10-11', 160.00, 2, 102),
    (9003, 9003, 9003, 103, 2, 'Served', '2022-10-12', 200.00, 3, 103),
    (9004, 9004, 9004, 104, 4, 'Served', '2022-10-13', 70.00, 4, 104),
    (9005, 9005, 9005, 105, 1, 'Served', '2022-10-14', 55.00, 5, 105)
ON DUPLICATE KEY UPDATE
    OrderID = VALUES(OrderID),
    booking_id = VALUES(booking_id),
    item_id = VALUES(item_id),
    quantity = VALUES(quantity),
    order_status = VALUES(order_status),
    OrderDate = VALUES(OrderDate),
    TotalCost = VALUES(TotalCost),
    CustomerID = VALUES(CustomerID),
    MenuID = VALUES(MenuID);
