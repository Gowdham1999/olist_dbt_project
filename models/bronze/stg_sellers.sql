SELECT 
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state,
    CURRENT_TIMESTAMP() silver_loaded_at
FROM {{source('sources', 'olist_sellers')}}