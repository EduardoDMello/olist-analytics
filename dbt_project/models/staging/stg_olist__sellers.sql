SELECT
    CAST(seller_id AS VARCHAR) AS seller_id,
    CAST(seller_zip_code_prefix AS VARCHAR) AS seller_zip_code_prefix,
    seller_city,
    seller_state,
    _loaded_at,
    _source_file
FROM {{ source('olist', 'sellers') }}
