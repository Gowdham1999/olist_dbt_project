SELECT 
    order_id,
    customer_id,
    order_status,
    CASE WHEN (order_status == 'DELIVERED') THEN TRUE ELSE FALSE END AS is_delivered,
    CASE WHEN (order_status == 'CANCELED') THEN TRUE ELSE FALSE END AS is_canceled,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date,
    DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) delivery_days_actual,
    DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date) delivery_vs_estimated_days,
    CURRENT_TIMESTAMP() silver_loaded_at
FROM {{ ref('stg_orders') }}