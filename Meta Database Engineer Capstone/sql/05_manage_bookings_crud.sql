USE LittleLemonDB;

-- Task 1: Add a booking.
DROP PROCEDURE IF EXISTS AddBooking;
DELIMITER //
CREATE PROCEDURE AddBooking(
    IN booking_id INT,
    IN customer_id INT,
    IN booking_date DATE,
    IN table_number INT
)
BEGIN
    DECLARE resolved_table_id INT;

    SELECT t.table_id
    INTO resolved_table_id
    FROM Tables AS t
    WHERE t.table_number = table_number;

    INSERT INTO Bookings
        (BookingID, booking_id, CustomerID, customer_id, table_id,
         BookingDate, booking_date, TableNumber, booking_time,
         number_of_guests, booking_status)
    VALUES
        (booking_id, booking_id, customer_id, customer_id,
         resolved_table_id, booking_date, booking_date, table_number,
         '18:00:00', 2, 'Confirmed');

    SELECT 'New booking added' AS Confirmation;
END//
DELIMITER ;

CALL AddBooking(9, 3, '2022-12-30', 4);

-- Task 2: Change a booking's date.
DROP PROCEDURE IF EXISTS UpdateBooking;
DELIMITER //
CREATE PROCEDURE UpdateBooking(IN booking_id INT, IN booking_date DATE)
BEGIN
    UPDATE Bookings
    SET BookingDate = booking_date,
        booking_date = booking_date
    WHERE BookingID = booking_id;

    SELECT CONCAT('Booking ', booking_id, ' updated') AS Confirmation;
END//
DELIMITER ;

CALL UpdateBooking(9, '2022-12-17');

-- Task 3: Delete a booking.
DROP PROCEDURE IF EXISTS CancelBooking;
DELIMITER //
CREATE PROCEDURE CancelBooking(IN booking_id INT)
BEGIN
    DELETE FROM Bookings
    WHERE BookingID = booking_id;

    SELECT CONCAT('Booking ', booking_id, ' cancelled') AS Confirmation;
END//
DELIMITER ;

CALL CancelBooking(9);
