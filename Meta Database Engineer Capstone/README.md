# Little Lemon Booking System — Database Engineer Capstone

This capstone extends the repository's existing Little Lemon relational model with the course exercise fields and reports. The original columns and relationships remain in place; the migration backfills the new fields from the existing customers, bookings, menu items, and orders.

## Database schema

Run [`sql/01_little_lemon_schema.sql`](./sql/01_little_lemon_schema.sql) first. It creates/selects `LittleLemonDB`, retains the repository's existing `Customers`, `Tables`, `Bookings`, `MenuItems`, and `Orders` structures, and adds the course-facing ID/date aliases and fields:

- Customer `CustomerID`, `FullName`, and `ContactNumber`
- Menu item `MenuItemsID`, `CourseName`, `StarterName`, `DesertName`, and `DrinkName`
- Menu `MenuID`, `MenuItemsID`, `MenuName`, and `Cuisine`
- Booking `BookingID`, `BookingDate`, `CustomerID`, and `TableNumber`
- Order `OrderID`, `OrderDate`, `TotalCost`, `CustomerID`, and `MenuID`

The existing primary key columns (`customer_id`, `item_id`, `booking_id`, and `order_id`) remain the physical primary keys to preserve the established relationships. The requested `CustomerID`, `BookingID`, and `OrderID` are unique, backfilled aliases; `MenuItemsID` is a unique foreign-key target for `Menus`. The migration also backfills order customer/menu/date/cost data from the old relations. `01_little_lemon_schema.sql` seeds example customers, menus, and orders; some orders exceed both requested sales thresholds, and some have a quantity greater than two.

> **Fixture behavior:** `sql/04_check_available_bookings.sql` upserts booking IDs 1–4 to the exact exercise dates, tables, and customer IDs. This intentionally replaces any pre-existing booking data at those IDs. The sample `CancelOrder(5)` call deletes order 5 if it already exists.

## SQL exercises

Run these scripts in order after the schema script:

1. [`sql/02_sales_reports.sql`](./sql/02_sales_reports.sql) — creates `OrdersView`, runs the four-table sales join, and demonstrates the `ANY` subquery.
2. [`sql/03_optimized_queries.sql`](./sql/03_optimized_queries.sql) — creates and calls `GetMaxQuantity`, tests the `GetOrderDetail` prepared statement, and creates/calls `CancelOrder`.
3. [`sql/04_check_available_bookings.sql`](./sql/04_check_available_bookings.sql) — loads booking fixtures, checks availability, and demonstrates transactional booking validation.
4. [`sql/05_manage_bookings_crud.sql`](./sql/05_manage_bookings_crud.sql) — adds, updates, and cancels a booking using stored procedures.

Use MySQL Workbench or a MySQL command-line client. For example:

```sh
mysql -u your_username -p < sql/01_little_lemon_schema.sql
mysql -u your_username -p < sql/02_sales_reports.sql
mysql -u your_username -p < sql/03_optimized_queries.sql
mysql -u your_username -p < sql/04_check_available_bookings.sql
mysql -u your_username -p < sql/05_manage_bookings_crud.sql
```

## Python database client

The Module 3 exercises are provided in both [`python/little_lemon_client.py`](./python/little_lemon_client.py) and [`python/little_lemon_client.ipynb`](./python/little_lemon_client.ipynb). They connect to `LittleLemonDB`, show all tables, and print customer contact information for orders over $60. The script closes its cursor and connection even if a query fails.

Install the connector if needed:

```sh
python -m pip install mysql-connector-python
```

Set credentials in the environment rather than storing real credentials in source:

```sh
export LITTLE_LEMON_DB_USER="your_username"
export LITTLE_LEMON_DB_PASSWORD="your_password"
python python/little_lemon_client.py
```

For Jupyter, launch the notebook in an environment where those variables are set. The example placeholder credentials can also be edited in the notebook.

## Tableau dashboard

The existing dashboard concept summarizes booking trends, menu-item quantities, booking status, and average guests per booking. It also supports category-level revenue reporting from order quantity and menu-item price. The dashboard image is available at [`../docs/little_lemon_tableau_dashboard.png`](../docs/little_lemon_tableau_dashboard.png), with the reporting plan at [`../docs/tableau_report_plan.md`](../docs/tableau_report_plan.md).

## Milestone commits

From the repository root, create a branch and commit the capstone files in milestones:

```sh
git checkout -b feat/little-lemon-capstone

git add "Meta Database Engineer Capstone/sql/01_little_lemon_schema.sql"
git commit -m "Add Little Lemon schema migration and seed data" \
  -m "Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>"

git add "Meta Database Engineer Capstone/sql/02_sales_reports.sql" \
        "Meta Database Engineer Capstone/sql/03_optimized_queries.sql"
git commit -m "Add Little Lemon sales and optimized query exercises" \
  -m "Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>"

git add "Meta Database Engineer Capstone/sql/04_check_available_bookings.sql" \
        "Meta Database Engineer Capstone/sql/05_manage_bookings_crud.sql"
git commit -m "Add Little Lemon booking procedures" \
  -m "Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>"

git add "Meta Database Engineer Capstone/python/little_lemon_client.py" \
        "Meta Database Engineer Capstone/python/little_lemon_client.ipynb" \
        "Meta Database Engineer Capstone/README.md"
git commit -m "Add Little Lemon Python client and capstone guide" \
  -m "Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>"

git push -u origin feat/little-lemon-capstone
```
