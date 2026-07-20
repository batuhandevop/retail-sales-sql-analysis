"""
Load the Superstore CSV into a SQLite database so we can query it with SQL.
Cleans up column names (snake_case) and parses the dates along the way.
"""

import sqlite3
import pandas as pd

# The Superstore file uses Latin-1 encoding, not UTF-8.
df = pd.read_csv("data/superstore.csv", encoding="latin-1")

# SQL is a lot nicer without spaces and hyphens in column names.
df.columns = (
    df.columns.str.strip().str.lower()
    .str.replace(" ", "_").str.replace("-", "_")
)

# Store dates as ISO text (YYYY-MM-DD) so SQLite can sort and extract them.
for col in ["order_date", "ship_date"]:
    df[col] = pd.to_datetime(df[col], format="%m/%d/%Y").dt.strftime("%Y-%m-%d")

conn = sqlite3.connect("superstore.db")
df.to_sql("orders", conn, if_exists="replace", index=False)
conn.close()

print(f"Loaded {len(df)} rows into superstore.db (table: orders)")
print("Columns:", ", ".join(df.columns))
