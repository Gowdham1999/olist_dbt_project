SELECT 
    geolocation_zip_code_prefix,
    AVG(geolocation_lat) geolocation_lat,
    AVG(geolocation_lng) geolocation_lng,
    MIN(geolocation_city) geolocation_city,
    MIN(geolocation_state) geolocation_state,
    CURRENT_TIMESTAMP() silver_loaded_at
FROM {{ ref('stg_geolocation') }}
GROUP BY geolocation_zip_code_prefix