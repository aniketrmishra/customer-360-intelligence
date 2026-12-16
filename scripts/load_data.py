
from pathlib import Path
from getpass import getpass
import re
import pandas as pd
from sqlalchemy import create_engine
from sqlalchemy.engine import URL

# Locate the project and CSV file
project_dir = Path(__file__).resolve().parents[1]

csv_path = (
    project_dir
    / "data"
    / "raw"
    / "WA_Fn-UseC_-Telco-Customer-Churn.csv"
)

if not csv_path.exists():
    raise FileNotFoundError(f"Dataset not found: {csv_path}")

# Read original data without changing blank values
df = pd.read_csv(
    csv_path,
    dtype="string",
    keep_default_na=False
)

# Standardise column names
def standardise_column(name):
    name = re.sub(r"([a-z0-9])([A-Z])", r"\1_\2", name)
    name = re.sub(r"[^a-zA-Z0-9]+", "_", name)
    return name.strip("_").lower()

df.columns = [
    standardise_column(column)
    for column in df.columns
]

# PostgreSQL credentials
username = input("PostgreSQL username [postgres]: ").strip() or "postgres"
password = getpass("PostgreSQL password: ")

connection_url = URL.create(
    drivername="postgresql+psycopg2",
    username=username,
    password=password,
    host="localhost",
    port=5432,
    database="customer360"
)

engine = create_engine(connection_url)

# Import raw data into PostgreSQL
df.to_sql(
    name="telco_raw",
    con=engine,
    schema="public",
    if_exists="replace",
    index=False,
    chunksize=1000,
    method="multi"
)

# Verify imported records
with engine.connect() as connection:
    result = pd.read_sql(
        "SELECT COUNT(*) AS total_records FROM public.telco_raw",
        connection
    )

print("\nDATA IMPORT COMPLETED")
print("---------------------")
print("Records loaded:", result.iloc[0, 0])
print("Columns loaded:", len(df.columns))
print("Database: customer360")
print("Table: public.telco_raw")

engine.dispose()
