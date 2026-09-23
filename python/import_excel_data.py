import os
import re

import pandas as pd
import mysql.connector
from mysql.connector import Error

EXCEL_PATH = os.path.join(os.path.dirname(os.path.dirname(__file__)), 'data', 'LittleLemon_data.xlsx')
DB_CONFIG = {
    'host': 'localhost',
    'port': 3306,
    'user': 'aungyadanaroo',
    'password': os.getenv('LITTLE_LEMON_DB_PASSWORD', ''),
    'database': 'LittleLemonDB',
    'autocommit': True,
}


def sanitize_column_name(name: str) -> str:
    cleaned = str(name).strip()
    cleaned = cleaned.replace(' ', '_')
    cleaned = re.sub(r'[^0-9A-Za-z_]+', '_', cleaned)
    cleaned = re.sub(r'_+', '_', cleaned).strip('_')
    return cleaned.lower() or 'column_value'


def split_name(full_name: str) -> tuple[str, str]:
    raw = str(full_name or 'Customer').strip()
    parts = raw.split()
    if len(parts) == 1:
        return parts[0], 'Customer'
    return parts[0], ' '.join(parts[1:])


def normalize_datetime(value):
    if pd.isna(value):
        return None
    dt = pd.to_datetime(value)
    return dt.strftime('%Y-%m-%d')


def read_excel_sheet() -> pd.DataFrame:
    df = pd.read_excel(EXCEL_PATH, sheet_name='Orders')
    df.columns = [sanitize_column_name(col) for col in df.columns]
    return df


def create_staging_table(cursor, columns):
    column_sql = ',\n'.join(f'`{col}` TEXT' for col in columns)
    cursor.execute('DROP TABLE IF EXISTS excel_order_staging')
    cursor.execute(f'CREATE TABLE excel_order_staging (\n{column_sql}\n)')


def ensure_item(cursor, item_name, category='General', price=10.00):
    item_name = str(item_name).strip()
    if not item_name:
        return None
    cursor.execute('SELECT item_id FROM MenuItems WHERE item_name = %s', (item_name,))
    row = cursor.fetchone()
    if row:
        return row[0]
    cursor.execute(
        'INSERT INTO MenuItems (item_name, category, price) VALUES (%s, %s, %s)',
        (item_name, category, float(price))
    )
    return cursor.lastrowid


def import_excel_data() -> None:
    df = read_excel_sheet()
    df = df.drop_duplicates().copy()

    # Normalize the raw workbook values before import
    df['quantity'] = pd.to_numeric(df.get('quantity', 1), errors='coerce').fillna(1).astype(int)
    df['order_date'] = df.get('order_date').apply(normalize_datetime)
    df['delivery_date'] = df.get('delivery_date').apply(normalize_datetime)
    df['customer_name'] = df.get('customer_name', '').fillna('Customer')
    df['customer_id'] = df.get('customer_id', '').astype(str).fillna('UNKNOWN')
    df['cost'] = pd.to_numeric(df.get('cost', 0), errors='coerce').fillna(0)
    df['sales'] = pd.to_numeric(df.get('sales', 0), errors='coerce').fillna(0)

    connection = mysql.connector.connect(**DB_CONFIG)
    cursor = connection.cursor()

    try:
        create_staging_table(cursor, list(df.columns))
        placeholders = ', '.join(['%s'] * len(df.columns))
        insert_sql = (
            f"INSERT INTO excel_order_staging ({', '.join(f'`{col}`' for col in df.columns)}) "
            f"VALUES ({placeholders})"
        )
        rows = [tuple(None if pd.isna(value) else value for value in row) for row in df.itertuples(index=False, name=None)]
        cursor.executemany(insert_sql, rows)
        print(f'Imported {len(rows)} rows into excel_order_staging')

        # Create a stable mapping from raw customer IDs to integer customer_id values in the normalized schema
        customer_rows = df[['customer_id', 'customer_name', 'city', 'country', 'postal_code', 'country_code']].drop_duplicates().copy()
        customer_lookup = {}
        customer_count = 0
        for _, row in customer_rows.iterrows():
            raw_customer_id = str(row['customer_id'])
            if raw_customer_id in customer_lookup:
                continue
            first_name, last_name = split_name(row['customer_name'])
            email = f"{first_name.lower()}.{last_name.lower()}.{customer_count}@littlelemon.local"
            email = re.sub(r'[^a-z0-9.@_-]+', '', email)
            cursor.execute(
                'INSERT INTO Customers (first_name, last_name, phone, email) VALUES (%s, %s, %s, %s)',
                (first_name, last_name, raw_customer_id[:20], email)
            )
            customer_lookup[raw_customer_id] = cursor.lastrowid
            customer_count += 1
        print(f'Normalized {customer_count} customer rows')

        # Convert each Excel order row into one booking with a generated table ID
        for index, row in df.iterrows():
            raw_customer_id = str(row['customer_id'])
            table_id = (index % 6) + 1
            booking_date = normalize_datetime(row.get('order_date'))
            booking_time = '19:00:00'
            guest_count = int(row.get('quantity', 1)) if pd.notna(row.get('quantity', 1)) else 1
            cursor.execute(
                'INSERT INTO Bookings (customer_id, table_id, booking_date, booking_time, number_of_guests, booking_status) VALUES (%s, %s, %s, %s, %s, %s)',
                (customer_lookup.get(raw_customer_id), table_id, booking_date, booking_time, guest_count, 'Confirmed')
            )
            booking_id = cursor.lastrowid

            item_names = []
            for key, category_name in [('course_name', 'Course'), ('starter_name', 'Starter'), ('desert_name', 'Dessert'), ('drink', 'Drink'), ('sides', 'Sides')]:
                value = row.get(key)
                if pd.notna(value) and str(value).strip():
                    item_names.append((str(value).strip(), category_name))

            if not item_names:
                item_name = 'General Dish'
                item_category = 'General'
                item_names = [(item_name, item_category)]

            for item_name, item_category in item_names:
                item_id = ensure_item(cursor, item_name, item_category, row.get('cost', 10) / max(row.get('quantity', 1), 1))
                if item_id is None:
                    continue
                cursor.execute(
                    'INSERT INTO Orders (booking_id, item_id, quantity, order_status) VALUES (%s, %s, %s, %s)',
                    (booking_id, item_id, int(row.get('quantity', 1)), 'Served')
                )

        print('Excel workbook successfully transformed into normalized Little Lemon tables.')
    except Error as exc:
        print(f'MySQL import error: {exc}')
        raise
    finally:
        cursor.close()
        connection.close()


if __name__ == '__main__':
    import_excel_data()
