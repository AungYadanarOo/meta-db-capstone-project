USE LittleLemonDB;

-- Task 1: Load the four requested booking fixtures. The existing model also
-- requires a table_id, booking_time, and number_of_guests.
INSERT INTO Bookings
    (BookingID, booking_id, BookingDate, booking_date, TableNumber,
     CustomerID, customer_id, table_id, booking_time,
     number_of_guests, booking_status)
VALUES
    (1, 1, '2022-10-10', '2022-10-10', 5, 1, 1, (SELECT table_id FROM Tables WHERE table_number = 5), '18:00:00', 2, 'Confirmed'),
    (2, 2, '2022-11-12', '2022-11-12', 3, 3, 3, (SELECT table_id FROM Tables WHERE table_number = 3), '18:00:00', 2, 'Confirmed'),
    (3, 3, '2022-10-11', '2022-10-11', 2, 2, 2, (SELECT table_id FROM Tables WHERE table_number = 2), '18:00:00', 2, 'Confirmed'),
    (4, 4, '2022-10-13', '2022-10-13', 2, 1, 1, (SELECT table_id FROM Tables WHERE table_number = 2), '18:00:00', 2, 'Confirmed')
ON DUPLICATE KEY UPDATE
    BookingID = VALUES(BookingID),
    BookingDate = VALUES(BookingDate),
    booking_date = VALUES(booking_date),
    TableNumber = VALUES(TableNumber),
    CustomerID = VALUES(CustomerID),
    customer_id = VALUES(customer_id),
    table_id = VALUES(table_id),
    booking_time = VALUES(booking_time),
    number_of_guests = VALUES(number_of_guests),
    booking_status = VALUES(booking_status);

UPDATE Orders o
JOIN Bookings b ON b.booking_id = o.booking_id
SET o.CustomerID = b.CustomerID,
    o.OrderDate = b.BookingDate;

SELECT * FROM Bookings;

-- Task 2: Check whether a table is already booked for a date.
DROP PROCEDURE IF EXISTS CheckBooking;
DELIMITER //
CREATE PROCEDURE CheckBooking(IN booking_date DATE, IN table_number INT)
BEGIN
    DECLARE booking_count INT DEFAULT 0;

    SELECT COUNT(*)
    INTO booking_count
    FROM Bookings
    WHERE BookingDate = booking_date
      AND TableNumber = table_number;

    IF booking_count > 0 THEN
        SELECT CONCAT('Table ', table_number, ' is already booked') AS `Booking status`;
    ELSE
        SELECT CONCAT('Table ', table_number, ' is available') AS `Booking status`;
    END IF;
END//
DELIMITER ;

CALL CheckBooking('2022-11-12', 3);

-- Task 3: Insert only when the table is free for the selected date.
DROP PROCEDURE IF EXISTS AddValidBooking;
DELIMITER //
CREATE PROCEDURE AddValidBooking(IN booking_date DATE, IN table_number INT)
BEGIN
    DECLARE booking_count INT DEFAULT 0;
    DECLARE resolved_table_id INT;
    DECLARE resolved_booking_id INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT COUNT(*)
    INTO booking_count
    FROM Bookings
    WHERE BookingDate = booking_date
      AND TableNumber = table_number;

    IF booking_count > 0 THEN
        ROLLBACK;
        SELECT CONCAT(
            'Table ', table_number,
            ' is already booked - booking cancelled'
        ) AS `Booking status`;
    ELSE
        SELECT COALESCE(MAX(BookingID), 0) + 1
        INTO resolved_booking_id
        FROM Bookings;

        SELECT t.table_id
        INTO resolved_table_id
        FROM Tables AS t
        WHERE t.table_number = table_number;

        INSERT INTO Bookings
            (BookingID, booking_id, CustomerID, customer_id, table_id,
             BookingDate, booking_date, TableNumber, booking_time,
             number_of_guests, booking_status)
        VALUES
            (resolved_booking_id, resolved_booking_id, 1, 1,
             resolved_table_id, booking_date, booking_date, table_number,
             '18:00:00', 2, 'Confirmed');

        COMMIT;
        SELECT CONCAT(
            'Table ', table_number,
            ' is booked successfully'
        ) AS `Booking status`;
    END IF;
END//
DELIMITER ;

CALL AddValidBooking('2022-12-17', 6);
CALL AddValidBooking('2022-10-10', 5);
