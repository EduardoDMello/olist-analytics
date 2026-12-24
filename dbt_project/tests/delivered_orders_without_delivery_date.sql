{{ config(severity='warn') }}

SELECT order_id
FROM {{ ref('stg_olist__orders') }}
WHERE order_status = 'delivered'
    AND delivered_at IS NULL
