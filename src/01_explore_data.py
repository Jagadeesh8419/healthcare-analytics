import pandas as pd

# Load the dataset
df = pd.read_csv("data/raw/KaggleV2-May-2016.csv")

# Dataset dimensions
print("\nDataset Shape:")
print(df.shape)

# Column names
print("\nColumn Names:")
print(df.columns.tolist())

# Data types
print("\nData Types:")
print(df.dtypes)

# Missing values
print("\nMissing Values:")
print(df.isnull().sum())

# Duplicate records
print("\nDuplicate Rows:")
print(df.duplicated().sum())

# Age validation
print("\nMinimum Age:", df["Age"].min())
print("Maximum Age:", df["Age"].max())
print("Negative Ages:", (df["Age"] < 0).sum())

# Appointment ID validation
print("\nDuplicate Appointment IDs:")
print(df["AppointmentID"].duplicated().sum())

# Appointment outcomes
print("\nNo-show Distribution:")
print(df["No-show"].value_counts())

# Gender distribution
print("\nGender Distribution:")
print(df["Gender"].value_counts())

# SMS distribution
print("\nSMS Distribution:")
print(df["SMS_received"].value_counts())

# Date validation
scheduled = pd.to_datetime(df["ScheduledDay"], utc=True)
appointment = pd.to_datetime(df["AppointmentDay"], utc=True)

print("\nInvalid Appointment Dates:")
print((appointment.dt.normalize() < scheduled.dt.normalize()).sum())