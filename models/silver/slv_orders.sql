{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key='order_id'
) }}

WITH source_orders AS (
    SELECT
        order_id,
        customer_id,
        order_status,
        order_purchase_timestamp,
        order_approved_at,
        order_delivered_carrier_date,
        order_delivered_customer_date,
        order_estimated_delivery_date
    FROM {{ ref('stg_orders') }}
    WHERE order_id IS NOT NULL
    {% if var('max_purchase_ts', none) is not none %}
        AND order_purchase_timestamp <= TIMESTAMP('{{ var("max_purchase_ts") }}')
    {% endif %}
    {% if is_incremental() %}
        AND order_purchase_timestamp > (
            SELECT COALESCE(MAX(order_purchase_timestamp), TIMESTAMP('1900-01-01'))
            FROM {{ this }}
        )
    {% endif %}
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY order_id
        ORDER BY order_purchase_timestamp DESC NULLS LAST
    ) = 1
)
SELECT
    order_id,
    customer_id,
    order_status,
    order_status = 'DELIVERED' AS is_delivered,
    order_status = 'CANCELED'  AS is_canceled,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date,
    DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) delivery_days_actual,
    DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date) delivery_vs_estimated_days,
    CURRENT_TIMESTAMP() silver_loaded_at
FROM source_orders
