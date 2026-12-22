# Technical Decisions — Olist Analytics

## Session 1

### Source grain

| Source | Candidate key |
|---|---|
| Orders | order_id |
| Customers | customer_id |
| Order items | order_id + order_item_id |
| Order payments | order_id + payment_sequential |
| Order reviews | review_id + order_id |
| Products | product_id |
| Sellers | seller_id |
| Category translation | product_category_name |
| Geolocation | No reliable unique key |

### Data quality findings

Geolocation: 261,831 redundant records.

    SELECT COUNT(*) - COUNT(DISTINCT (
        geolocation_zip_code_prefix,
        geolocation_lat,
        geolocation_lng,
        geolocation_city,
        geolocation_state
    )) AS redundant_records
    FROM raw.olist_geolocation_dataset;

Delivered orders without delivery timestamp: 8.

    SELECT COUNT(*)
    FROM raw.olist_orders_dataset
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NULL;

### ETL vs. ELT

ETL transforms data before loading. ELT loads raw data before
transforming it in the destination. This project follows ELT,
using DuckDB as the compute engine and dbt for transformations.

### Ingestion decisions

- Idempotent ingestion using CREATE OR REPLACE TABLE.
- Transactions to prevent partial updates.
- Required CSV validation and structured logging.
- Source freshness based on ingestion timestamps.
- Business data recency must be monitored separately.

### Benchmark

DuckDB native: 0.518s.
Pandas + DuckDB: 0.721s.

Direct DuckDB ingestion was selected for its performance,
simpler architecture and convenient type inference.
Results are specific to this in-memory benchmark.
