# Tableau Reporting Plan for Little Lemon

## Data sources

Use the generated CSV files from the `data/` folder:

- `little_lemon_bookings.csv`
- `little_lemon_orders.csv`

## Suggested worksheets

1. Bookings by Day
   - Dimension: `booking_date`
   - Measure: count of bookings

2. Average Guests per Booking
   - Dimension: `booking_date`
   - Measure: average `number_of_guests`

3. Popular Menu Items
   - Use `Orders` joined to `MenuItems`
   - Measure: sum of `quantity`

4. Booking Status Summary
   - Dimension: `booking_status`
   - Measure: count of bookings

5. Revenue by Menu Category
   - Use `MenuItems` and `Orders`
   - Calculation: `SUM(quantity * price)`

## Dashboard concept

Create a dashboard with four tiles:

- bookings trend
- quantity sold by menu item
- booking status breakdown
- average guest count

## PNG export

After creating the worksheets and dashboard in Tableau, export the final dashboard as:

`docs/little_lemon_tableau_dashboard.png`

This file should be added to the repository as the required visual evidence for the assessment.
