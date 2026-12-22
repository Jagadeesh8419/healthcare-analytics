import pandas as pd
import mysql.connector
from getpass import getpass

# Read cleaned dataset
df = pd.read_csv("data/processed/appointments_cleaned.csv")

# Connect to MySQL
connection = mysql.connector.connect(
    host="localhost",
    port=3306,
    user="root",
    password=getpass("Enter MySQL password: "),
    database="healthcare_analytics"
)

cursor = connection.cursor()

try:
    # Prevent duplicate loading
    cursor.execute("SELECT COUNT(*) FROM appointments")
    existing_count = cursor.fetchone()[0]

    if existing_count > 0:
        raise ValueError("Table already contains data. Loading stopped.")

    # Prepare SQL insert statement
    query = """
    INSERT INTO appointments (
        gender, scheduled_date, appointment_date,
        age, neighbourhood, scholarship,
        hypertension, diabetes, alcoholism,
        disability, sms_received, no_show,
        waiting_days, appointment_weekday
    )
    VALUES (%s, %s, %s, %s, %s, %s, %s,
            %s, %s, %s, %s, %s, %s, %s)
    """

    # Match CSV columns to SQL columns
    columns = [
        "gender", "scheduled_date", "appointment_date",
        "age", "neighbourhood", "scholarship",
        "hypertension", "diabetes", "alcoholism",
        "disability", "sms_received", "no_show",
        "waiting_days", "appointment_weekday"
    ]

    records = list(df[columns].itertuples(index=False, name=None))

    # Insert in batches
    batch_size = 5000

    for i in range(0, len(records), batch_size):
        batch = records[i:i + batch_size]
        cursor.executemany(query, batch)

        print(f"Loaded {min(i + batch_size, len(records))} records")

    # Validate record count
    cursor.execute("SELECT COUNT(*) FROM appointments")
    loaded_count = cursor.fetchone()[0]

    if loaded_count != len(df):
        raise ValueError("Record count mismatch!")

    connection.commit()

    print("\nData loading successful!")
    print("CSV records:", len(df))
    print("MySQL records:", loaded_count)

except Exception as error:
    connection.rollback()
    print("Loading failed:", error)

finally:
    cursor.close()
    connection.close()