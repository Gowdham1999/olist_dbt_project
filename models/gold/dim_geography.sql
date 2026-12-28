SELECT
    {{ generate_surrogate_key(['geolocation_zip_code_prefix']) }} geography_sk,
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state,
    CURRENT_TIMESTAMP() gold_loaded_at
FROM {{ ref('slv_geolocation') }}