SELECT 
    CAST(order_id AS STRING) order_id,
    CAST(product_id AS STRING) product_id,
    CAST(seller_id AS STRING) seller_id,
    CAST(order_item_id AS INT) order_item_id,
    CAST(shipping_limit_date AS TIMESTAMP) shipping_limit_date,
    CAST(price AS FLOAT) price,
    CAST(freight_value AS FLOAT) freight_value,
    CURRENT_TIMESTAMP() bronze_loaded_at
FROM {{source('sources', 'olist_order_items')}}