SELECT
    {{ generate_surrogate_key(['seller_id']) }} seller_sk,
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state,
    CURRENT_TIMESTAMP() gold_loaded_at
FROM {{ ref('slv_sellers') }}
LEFT JOIN {{ ref('slv_geolocation') }}
    ON seller_zip_code_prefix = geolocation_zip_code_prefix