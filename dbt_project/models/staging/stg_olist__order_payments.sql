SELECT
    CAST(order_id AS VARCHAR) AS order_id,
    CAST(payment_sequential AS INTEGER) AS payment_sequential,
    payment_type,
    CAST(payment_installments AS INTEGER) AS payment_installments,
    CAST(payment_value AS DECIMAL(18,2)) AS payment_value,
    _loaded_at,
    _source_file
FROM {{ source('olist', 'order_payments') }}
