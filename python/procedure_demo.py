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


def run_procedure(proc_name, params=()):
    connection = mysql.connector.connect(**DB_CONFIG)
    cursor = connection.cursor()
    try:
        cursor.callproc(proc_name, params)
        for result in cursor.stored_results():
            print(result.fetchall())
    except Error as exc:
        print(f'Procedure error for {proc_name}: {exc}')
    finally:
        cursor.close()
        connection.close()


if __name__ == '__main__':
    print('Running GetMaxQuantity()...')
    run_procedure('GetMaxQuantity')

    print('\nAdding booking...')
    run_procedure('AddBooking', (1, 2, '2026-09-24', '19:00:00', 3))

    print('\nUpdating booking...')
    run_procedure('UpdateBooking', (1, 3, '2026-09-25', '18:45:00', 5))

    print('\nCancelling booking...')
    run_procedure('CancelBooking', (1,))
