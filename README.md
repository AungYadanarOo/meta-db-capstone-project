# Little Lemon Booking System

This project contains a MySQL database schema, stored procedures, and Python automation to support Little Lemon booking operations. It is designed to match the requirements for a booking system assessment, including data modeling, schema creation, procedure implementation, reporting preparation, and Tableau-ready analysis steps.

## Project structure

- `sql/` – SQL schema and stored procedures
- `python/` – Python client scripts and report-generation helpers
- `data/` – sample datasets for testing and demo
- `docs/` – project documentation, screenshots, and ER diagram assets

## Database design

The model includes the following core tables:

- `Customers`
- `Tables`
- `Bookings`
- `MenuItems`
- `Orders`

The schema supports booking management, menu item tracking, and quantity analysis for the `GetMaxQuantity()` procedure.

## Stored procedures

The database contains the required procedures:

- `GetMaxQuantity()`
- `ManageBooking()`
- `UpdateBooking()`
- `AddBooking()`
- `CancelBooking()`

## Setup

1. Create the MySQL database from the schema file in `sql/little_lemon_schema.sql`.
2. Load the sample data from `sql/little_lemon_sample_data.sql`.
3. Run the procedures from `sql/little_lemon_procedures.sql`.
4. Update database connection settings in `python/connect_mysql.py`.
5. Execute the Python demonstration script to validate the client connection.

## Tableau

The repository includes a Tableau-ready data plan and dashboard mockup in `docs/` so the same data model can be visualized in Tableau. You can export the relevant tables as CSV and build worksheets for:

- bookings by day
- most popular menu items
- average guest count by date
- booking status summary
- revenue by menu category

## Data files

The repository includes sample CSV files in `data/` for testing and demonstration purposes.

## Verification

The Python scripts are intended to be run with MySQL credentials configured locally. The project is designed for a MySQL environment and can be exported or connected in MySQL Workbench or Tableau.
