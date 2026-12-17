import mysql.connector

try:
    conn = mysql.connector.connect(
        host="localhost",
        user="root",
        password="Shree@sql123",           # Add your MySQL password here if you have one
        database="parking_system"
    )
    cursor = conn.cursor(dictionary=True)
    print("✅ Database connected successfully")

except mysql.connector.Error as e:
    print(f"❌ Database connection failed: {e}")
    conn = None
    cursor = None