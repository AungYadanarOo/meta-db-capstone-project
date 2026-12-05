"""Little Lemon MySQL client exercises."""

import os

import mysql.connector as connector


def main() -> None:
    connection = connector.connect(
        user=os.getenv("LITTLE_LEMON_DB_USER", "LittleLemonUser"),
        password=os.getenv("LITTLE_LEMON_DB_PASSWORD", "LittleLemonPassword"),
        db="LittleLemonDB",
    )
    cursor = None

    try:
        cursor = connection.cursor()

        show_tables_query = "SHOW tables"
        cursor.execute(show_tables_query)
        results = cursor.fetchall()
        print("Tables in LittleLemonDB:")
        print(results)

        promotional_campaign_query = """
            SELECT
                Customers.FullName,
                Customers.ContactNumber,
                Customers.Email,
                Orders.TotalCost
            FROM Customers
            INNER JOIN Orders
                ON Customers.CustomerID = Orders.CustomerID
            WHERE Orders.TotalCost > 60
            ORDER BY Orders.TotalCost DESC
        """
        cursor.execute(promotional_campaign_query)
        results = cursor.fetchall()
        print("\nCustomers eligible for the promotional campaign:")
        for full_name, contact_number, email, total_cost in results:
            print(
                f"Name: {full_name} | Contact: {contact_number} | "
                f"Email: {email} | Total cost: ${total_cost:.2f}"
            )
    finally:
        try:
            if cursor is not None:
                cursor.close()
        finally:
            connection.close()


if __name__ == "__main__":
    main()
