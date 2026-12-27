SELECT
    {{ generate_surrogate_key(['customer_id']) }} customer_sk,
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state,
    geolocation_lat,
    geolocation_lng,
    CURRENT_TIMESTAMP() gold_loaded_at
FROM {{ ref('slv_customers') }}
LEFT JOIN {{ ref('slv_geolocation') }}
    ON customer_zip_code_prefix = geolocation_zip_code_prefix