SELECT 
    CAST(order_id AS STRING) order_id,
    CAST(customer_id AS STRING) customer_id,
    UPPER(TRIM(order_status)) order_status,
    CAST(order_purchase_timestamp AS TIMESTAMP) order_purchase_timestamp,
    CAST(order_approved_at AS TIMESTAMP) order_approved_at,
    CAST(order_delivered_carrier_date AS TIMESTAMP) order_delivered_carrier_date,
    CAST(order_delivered_customer_date AS TIMESTAMP) order_delivered_customer_date,
    CAST(order_estimated_delivery_date AS TIMESTAMP) order_estimated_delivery_date,
    CURRENT_TIMESTAMP() bronze_loaded_at
FROM {{source('sources', 'olist_orders')}}