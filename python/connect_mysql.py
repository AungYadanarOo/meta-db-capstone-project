import os
import mysql.connector
from mysql.connector import Error

DB_CONFIG = {
    'host': 'localhost',
    'port': 3306,
    'user': 'aungyadanaroo',
    'password': os.getenv('LITTLE_LEMON_DB_PASSWORD', ''),
    'database': 'LittleLemonDB',
    'autocommit': True,
}


def get_connection():
    try:
        connection = mysql.connector.connect(**DB_CONFIG)
        if connection.is_connected():
            print('Connected to MySQL database')
        return connection
    except Error as exc:
        print(f'MySQL connection error: {exc}')
        raise


def fetch_bookings():
    connection = get_connection()
    cursor = connection.cursor(dictionary=True)
    cursor.execute('SELECT * FROM Bookings ORDER BY booking_date, booking_time')
    rows = cursor.fetchall()
    cursor.close()
    connection.close()
    return rows


if __name__ == '__main__':
    try:
        bookings = fetch_bookings()
        for booking in bookings:
            print(booking)
    except Exception as exc:
        print(f'Failed to fetch bookings: {exc}')
