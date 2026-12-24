SELECT
    CAST(order_id AS VARCHAR) AS order_id,
    CAST(order_item_id AS INTEGER) AS order_item_id,
    CAST(product_id AS VARCHAR) AS product_id,
    CAST(seller_id AS VARCHAR) AS seller_id,
    CAST(shipping_limit_date AS TIMESTAMP) AS shipping_limit_at,
    CAST(price AS DECIMAL(18,2)) AS price,
    CAST(freight_value AS DECIMAL(18,2)) AS freight_value,
    _loaded_at,
    _source_file
FROM {{ source('olist', 'order_items') }}
