SELECT 
    UPPER(TRIM(product_category_name)) product_category_name,
    UPPER(TRIM(product_category_name_english)) product_category_name_english,
    CURRENT_TIMESTAMP() bronze_loaded_at
FROM {{source('sources', 'olist_product_category_name')}}