SELECT
    {{ generate_surrogate_key(['oi.order_id', 'oi.order_item_id']) }} order_item_sk,
    oi.order_id,
    oi.order_item_id,
    o.customer_sk,
    p.product_sk,
    s.seller_sk,
    d.date_key shipping_limit_date_key,
    o.order_status,
    oi.price,
    oi.freight_value,
    ROUND(oi.total_item_value, 2) total_item_value,
    CURRENT_TIMESTAMP() gold_loaded_at
FROM {{ ref('slv_order_items') }} oi
LEFT JOIN {{ ref('dim_products') }} p
    ON oi.product_id = p.product_id
LEFT JOIN {{ ref('dim_sellers') }} s
    ON oi.seller_id = s.seller_id    
LEFT JOIN {{ ref('fct_orders') }} o
    ON oi.order_id = o.order_id     
LEFT JOIN {{ ref('dim_date') }} d
    ON DATE(oi.shipping_limit_date) = d.date_day