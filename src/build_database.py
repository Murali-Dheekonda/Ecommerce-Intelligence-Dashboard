import sqlite3
import pandas as pd
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent
PROCESSED_DIR = BASE_DIR / "data" / "processed"
DB_PATH = BASE_DIR / "sql" / "olist_ecommerce.db"

def main():
    conn = sqlite3.connect(DB_PATH)
    cursor = conn.cursor()

    for csv_file in sorted(PROCESSED_DIR.glob("*.csv")):
        table_name = csv_file.stem.replace("clean_", "")
        df = pd.read_csv(csv_file)
        df.to_sql(table_name, conn, if_exists="replace", index=False)
        print(f"Loaded table '{table_name}': {len(df):,} rows x {df.shape[1]} cols")

    # Add indexes on join keys for fast SQL queries
    indexes = [
        "CREATE INDEX IF NOT EXISTS idx_orders_order_id ON orders(order_id);",
        "CREATE INDEX IF NOT EXISTS idx_orders_customer_id ON orders(customer_id);",
        "CREATE INDEX IF NOT EXISTS idx_items_order_id ON order_items(order_id);",
        "CREATE INDEX IF NOT EXISTS idx_items_product_id ON order_items(product_id);",
        "CREATE INDEX IF NOT EXISTS idx_customers_id ON customers(customer_id);",
        "CREATE INDEX IF NOT EXISTS idx_customers_unique ON customers(customer_unique_id);",
        "CREATE INDEX IF NOT EXISTS idx_reviews_order_id ON reviews(order_id);",
        "CREATE INDEX IF NOT EXISTS idx_payments_order_id ON payments(order_id);"
    ]
    for sql in indexes:
        cursor.execute(sql)

    conn.commit()
    conn.close()
    print(f"\nSQLite database successfully built at: {DB_PATH}")

if __name__ == "__main__":
    main()
    