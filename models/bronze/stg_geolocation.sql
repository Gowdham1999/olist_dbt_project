SELECT 
    CAST(geolocation_zip_code_prefix AS STRING) geolocation_zip_code_prefix,
    CAST(geolocation_lat AS DOUBLE) geolocation_lat,
    CAST(geolocation_lng AS DOUBLE) geolocation_lng,
    UPPER(TRIM(geolocation_city)) geolocation_city,
    UPPER(TRIM(geolocation_state)) geolocation_state,
    CURRENT_TIMESTAMP() bronze_loaded_at
FROM {{source('sources', 'olist_geolocation')}}