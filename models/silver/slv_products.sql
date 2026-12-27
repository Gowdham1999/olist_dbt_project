SELECT 
    p.product_id,
    p.product_category_name,
    COALESCE(pc.product_category_name_english, 'UNKNOWN') product_category_name_english,
    CASE WHEN product_category_name_english == 'UNKNOWN' THEN FALSE ELSE TRUE END AS has_category_translation,
    p.product_name_length,
    p.product_description_length,
    p.product_photos_qty,
    p.product_weight_g,
    p.product_length_cm,
    p.product_height_cm,
    p.product_width_cm,
    (p.product_length_cm * p.product_height_cm * p.product_width_cm) product_volume_cm3,
    CURRENT_TIMESTAMP() silver_loaded_at
FROM {{ ref('stg_products') }} p
LEFT JOIN {{ ref('slv_category_translations') }} pc
    ON p.product_category_name = pc.product_category_name