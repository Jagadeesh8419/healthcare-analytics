import pandas as pd

# 1. Extract raw data
df = pd.read_csv("data/raw/KaggleV2-May-2016.csv")
original_count = len(df)

# 2. Standardize column names
df = df.rename(columns={
    "PatientId": "patient_id",
    "AppointmentID": "appointment_id",
    "Gender": "gender",
    "ScheduledDay": "scheduled_date",
    "AppointmentDay": "appointment_date",
    "Age": "age",
    "Neighbourhood": "neighbourhood",
    "Scholarship": "scholarship",
    "Hipertension": "hypertension",
    "Diabetes": "diabetes",
    "Alcoholism": "alcoholism",
    "Handcap": "disability",
    "SMS_received": "sms_received",
    "No-show": "no_show"
})

# 3. Convert dates
df["scheduled_date"] = pd.to_datetime(
    df["scheduled_date"], utc=True
).dt.normalize()

df["appointment_date"] = pd.to_datetime(
    df["appointment_date"], utc=True
).dt.normalize()

# 4. Calculate appointment waiting days
df["waiting_days"] = (
    df["appointment_date"] - df["scheduled_date"]
).dt.days

# 5. Remove invalid records
df = df[
    (df["age"] >= 0) &
    (df["waiting_days"] >= 0)
].copy()

# 6. Convert attendance status into numbers
df["no_show"] = df["no_show"].map({
    "Yes": 1,
    "No": 0
})

# 7. Create appointment weekday
df["appointment_weekday"] = (
    df["appointment_date"].dt.day_name()
)

# 8. Remove identifiers
df = df.drop(columns=["patient_id", "appointment_id"])

# 9. Save cleaned data
df.to_csv(
    "data/processed/appointments_cleaned.csv",
    index=False,
    date_format="%Y-%m-%d"
)

# 10. Validation summary
print("Original records:", original_count)
print("Cleaned records:", len(df))
print("Removed records:", original_count - len(df))
print("Remaining missing values:", df.isnull().sum().sum())
print("Data cleaning completed successfully!")