SELECT 
    CAST(product_id AS STRING) product_id,
    UPPER(TRIM(product_category_name)) product_category_name,
    CAST(product_name_lenght AS INT) product_name_length,
    CAST(product_description_lenght AS INT) product_description_length,
    CAST(product_photos_qty AS INT) product_photos_qty,
    CAST(product_weight_g AS INT) product_weight_g,
    CAST(product_length_cm AS INT) product_length_cm,
    CAST(product_height_cm AS INT) product_height_cm,
    CAST(product_width_cm AS INT) product_width_cm,
    CURRENT_TIMESTAMP() bronze_loaded_at
FROM {{source('sources', 'olist_products')}}