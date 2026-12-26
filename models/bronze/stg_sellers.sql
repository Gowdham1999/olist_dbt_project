SELECT 
    CAST(seller_id AS STRING) seller_id,
    CAST(seller_zip_code_prefix AS STRING) seller_zip_code_prefix,
    UPPER(TRIM(seller_city)) seller_city,
    UPPER(TRIM(seller_state)) seller_state,
    CURRENT_TIMESTAMP() bronze_loaded_at
FROM {{source('sources', 'olist_sellers')}}