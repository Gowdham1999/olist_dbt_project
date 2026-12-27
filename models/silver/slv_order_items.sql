-- The result is deterministic for each (order_id, order_item_id) combination. Deterministic means the same input always produces the same predictable output.
WITH ranked AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY order_id, order_item_id
            ORDER BY
                shipping_limit_date DESC,
                product_id,
                seller_id
        ) AS rn
   FROM {{ ref('stg_order_items') }}
)
SELECT
    order_id,
    product_id,
    seller_id,
    order_item_id,
    shipping_limit_date,
    price,
    freight_value,
    (price + freight_value) total_item_value,
    CURRENT_TIMESTAMP() silver_loaded_at
FROM ranked
WHERE rn = 1