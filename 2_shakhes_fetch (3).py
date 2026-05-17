import pyodbc
import requests
import time

SERVER = '192.168.1.131'
DATABASE = 'LotusibBI'
USERNAME = 'k.salehi'
PASSWORD = 'k.salehi'
API_URL = 'https://call2.tgju.org/ajax.json'

def fetch_and_save():
    try:
        # Get API data
        response = requests.get(API_URL, timeout=10)
        data = response.json()['current']
        
        # Connect to database
        conn = pyodbc.connect(
            f'DRIVER={{ODBC Driver 17 for SQL Server}};'
            f'SERVER={SERVER};DATABASE={DATABASE};UID={USERNAME};PWD={PASSWORD}'
        )
        cursor = conn.cursor()
        
        # Truncate table
        cursor.execute("TRUNCATE TABLE bi.shakhes")
        
        # Insert all items
        for key, values in data.items():
            cursor.execute("""
                INSERT INTO bi.shakhes 
                (item_key, price, high, low, change_amount, change_percent, direction, 
                 time_display, time_english, time_gregorian, timestamp)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            """, (
                key, values['p'], values['h'], values['l'], values['d'], 
                values.get('dp', '0'), values.get('dt', ''), values['t'], 
                values['t_en'], values['t-g'], values['ts']
            ))
        
        conn.commit()
        cursor.close()
        conn.close()
        print("Success")
        
    except Exception as e:
        print(f"Failed: {e}")

while True:
    fetch_and_save()
    time.sleep(120)