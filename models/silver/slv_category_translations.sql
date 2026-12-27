SELECT 
    product_category_name,
    MAX(product_category_name_english) product_category_name_english,
    CURRENT_TIMESTAMP() silver_loaded_at
FROM {{ ref('stg_product_category_name') }}
GROUP BY product_category_name