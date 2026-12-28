SELECT
    {{ generate_surrogate_key(['product_id']) }} product_sk,
    product_id,
    product_category_name,
    product_category_name_english,
    has_category_translation,
    product_name_length,
    product_description_length,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm,
    product_volume_cm3,
    CURRENT_TIMESTAMP() gold_loaded_at
FROM {{ ref('slv_products') }}