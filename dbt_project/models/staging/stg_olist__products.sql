SELECT
    CAST(p.product_id AS VARCHAR) AS product_id,
    p.product_category_name,
    t.product_category_name_english,
    CAST(p.product_name_lenght AS INTEGER) AS product_name_length,
    CAST(p.product_description_lenght AS INTEGER) AS product_description_length,
    CAST(p.product_photos_qty AS INTEGER) AS product_photos_qty,
    CAST(p.product_weight_g AS INTEGER) AS product_weight_g,
    CAST(p.product_length_cm AS INTEGER) AS product_length_cm,
    CAST(p.product_height_cm AS INTEGER) AS product_height_cm,
    CAST(p.product_width_cm AS INTEGER) AS product_width_cm,
    p._loaded_at,
    p._source_file
FROM {{ source('olist', 'products') }} p
LEFT JOIN {{ ref('product_category_name_translation') }} t
    ON p.product_category_name = t.product_category_name
