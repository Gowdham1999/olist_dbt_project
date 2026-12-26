SELECT 
    CAST(TRIM(customer_id) AS STRING) customer_id,
    CAST(TRIM(customer_unique_id) AS STRING) customer_unique_id,
    CAST(TRIM(customer_zip_code_prefix) AS STRING) customer_zip_code_prefix,
    UPPER(customer_city) customer_city,
    UPPER(customer_state) customer_state,
    CURRENT_TIMESTAMP() bronze_loaded_at
FROM {{source('sources', 'olist_customers')}}