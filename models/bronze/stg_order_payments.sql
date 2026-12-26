SELECT 
    CAST(order_id AS STRING) order_id,
    CAST(payment_sequential AS INT) payment_sequential,
    CAST(payment_installments AS INT) payment_installments,
    UPPER(TRIM(payment_type)) payment_type,
    CAST(payment_value AS FLOAT) payment_value,
    CURRENT_TIMESTAMP() bronze_loaded_at
FROM {{source('sources', 'olist_order_payments')}}