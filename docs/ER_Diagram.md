# Little Lemon ER Diagram

The following conceptual model describes the relationships between the main tables in the Little Lemon database.

- Customers has one-to-many relationship with Bookings.
- Tables has one-to-many relationship with Bookings.
- Bookings has one-to-many relationship with Orders.
- MenuItems has one-to-many relationship with Orders.

Entity relationship summary:

Customers (customer_id, first_name, last_name, phone, email)
  1 ───< Bookings (booking_id, customer_id, table_id, booking_date, booking_time, number_of_guests, booking_status)
  
Tables (table_id, table_number, seating_capacity)
  1 ───< Bookings

Bookings (booking_id, ...) 
  1 ───< Orders (order_id, booking_id, item_id, quantity, order_status)

MenuItems (item_id, item_name, category, price)
  1 ───< Orders

## Suggested diagram in MySQL Workbench

Create the tables and use Database > Synchronize Model or Model > Add Diagram to add the visual ER diagram in MySQL Workbench. The diagram should show the key foreign key relationships highlighted above.

## Export recommendation

Export the MySQL Workbench model as a PNG screenshot and save to `docs/little_lemon_er_diagram.png`.
