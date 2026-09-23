USE LittleLemonDB;
DELIMITER //

CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(quantity) AS MaxQuantity
    FROM Orders;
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
        INSERT INTO Bookings (
            customer_id,
            table_id,
            booking_date,
            booking_time,
            number_of_guests,
            booking_status
        )
        VALUES (
            p_customer_id,
            p_table_id,
            p_booking_date,
            p_booking_time,
            p_number_of_guests,
            'Confirmed'
        );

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
    INSERT INTO Bookings (
        customer_id,
        table_id,
        booking_date,
        booking_time,
        number_of_guests,
        booking_status
    )
    VALUES (
        p_customer_id,
        p_table_id,
        p_booking_date,
        p_booking_time,
        p_number_of_guests,
        'Confirmed'
    );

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
