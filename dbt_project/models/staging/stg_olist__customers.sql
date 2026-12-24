SELECT
    CAST(customer_id AS VARCHAR) AS customer_id,
    CAST(customer_unique_id AS VARCHAR) AS customer_unique_id,
    CAST(customer_zip_code_prefix AS VARCHAR) AS customer_zip_code_prefix,
    customer_city,
    customer_state,
    _loaded_at,
    _source_file
FROM {{ source('olist', 'customers') }}
