from extract.api_extract import extract_products, extract_users, extract_orders
from transform.clean import transform_products, transform_users, transform_orders
from load.db_load import load_table

def run_pipeline():
    print("--- Starting ETL pipeline ---")

    print("\n[1/3] Extracting from Fake Store API...")
    raw_products = extract_products()
    raw_users    = extract_users()
    raw_orders   = extract_orders()

    print("\n[2/3] Transforming data...")
    df_products = transform_products(raw_products)
    df_users    = transform_users(raw_users)
    df_orders   = transform_orders(raw_orders)

    print("\n[3/3] Loading into PostgreSQL...")
    load_table(df_products, "products")
    load_table(df_users,    "users")
    load_table(df_orders,   "orders")

    print("\n--- Pipeline complete ---")

if __name__ == "__main__":
    run_pipeline()