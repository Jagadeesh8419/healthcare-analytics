import mysql.connector
from getpass import getpass

password = getpass("Enter MySQL password: ")

connection = mysql.connector.connect(
    host="localhost",
    port=3306,
    user="root",
    password=password,
    database="healthcare_analytics"
)

cursor = connection.cursor()
cursor.execute("SELECT DATABASE()")

result = cursor.fetchone()

print("MySQL connection successful!")
print("Connected database:", result[0])

cursor.close()
connection.close()