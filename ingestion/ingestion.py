import duckdb
from pathlib import Path
import logging

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s | %(levelname)s | %(message)s"
)

BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "data"
DB_PATH = BASE_DIR / "olist.duckdb"

EXPECTED_FILES = [
    "olist_customers_dataset.csv",
    "olist_geolocation_dataset.csv",
    "olist_orders_dataset.csv",
    "olist_order_items_dataset.csv",
    "olist_order_payments_dataset.csv",
    "olist_order_reviews_dataset.csv",
    "olist_products_dataset.csv",
    "olist_sellers_dataset.csv",
    "product_category_name_translation.csv",
]

for filename in EXPECTED_FILES:
    csv_path = DATA_DIR / filename

    if not csv_path.is_file():
        logging.error(f"File not found: {filename}")
        raise FileNotFoundError(filename)

    if csv_path.stat().st_size == 0:
        logging.error(f"File empty: {filename}")
        raise ValueError(f"File empty: {filename}")


conn = duckdb.connect(str(DB_PATH))

conn.execute("CREATE SCHEMA IF NOT EXISTS raw")

conn.execute("BEGIN TRANSACTION")

try:
    for filename in EXPECTED_FILES:
        i = DATA_DIR / filename
        table_name = i.stem

        conn.execute(
            f"""
            CREATE OR REPLACE TABLE raw."{table_name}" AS
            SELECT
                *,
                CURRENT_TIMESTAMP AS _loaded_at,
                ? AS _source_file
            FROM read_csv_auto(?, header=true)
            """,
            [i.name, str(i)]
        )

        count = conn.execute(
            f'SELECT COUNT(*) FROM raw."{table_name}"'
        ).fetchone()[0]

        if count == 0:
            raise ValueError(f"File empty: {filename}")

        logging.info(f"{table_name}: {count} rows")

    conn.execute("COMMIT")
    logging.info("Ingestion completed successfully")

except Exception as e:
    conn.execute("ROLLBACK")
    logging.error(f"Ingestion rolled back: {e}")
    raise

finally:
    conn.close()