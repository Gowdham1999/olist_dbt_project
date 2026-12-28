WITH order_items AS (
    SELECT
        order_id,
        MAX(order_item_id) items_count,
        ROUND(SUM(price),2) items_subtotal,
        ROUND(SUM(freight_value),2) freight_total
    FROM {{ ref('slv_order_items') }}
    GROUP BY order_id
),
order_payments AS (
    SELECT
        order_id,
        ROUND(SUM(payment_value),2) payment_total,
        MAX(payment_installments) payment_installments_max,
        COUNT(DISTINCT(payment_type)) payment_types_count
    FROM {{ ref('slv_order_payments') }}
    GROUP BY order_id
),
order_reviews AS (
    SELECT
        order_id,
        review_score latest_review_score
    FROM {{ ref('slv_order_reviews') }}
    QUALIFY ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY review_answer_timestamp DESC) = 1
)
SELECT
    {{ generate_surrogate_key(['o.order_id']) }} order_sk,
    o.order_id,
    c.customer_sk,
    d.date_key order_purchase_date_key,
    o.order_status,
    o.is_delivered,
    o.is_canceled,
    oi.items_count,
    oi.items_subtotal,
    oi.freight_total,
    ROUND((oi.items_subtotal + oi.freight_total),2) order_gmv,
    p.payment_total,
    p.payment_installments_max,
    p.payment_types_count,
    or.latest_review_score,
    o.delivery_days_actual, 
    o.delivery_vs_estimated_days,
    CURRENT_TIMESTAMP() gold_loaded_at
FROM {{ ref('slv_orders') }} o
LEFT JOIN {{ ref('dim_customers') }} c
    ON o.customer_id = c.customer_id
LEFT JOIN {{ ref('dim_date') }} d
    ON DATE(o.order_purchase_timestamp) = d.date_day
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
LEFT JOIN order_payments p
    ON o.order_id = p.order_id
LEFT JOIN order_reviews or
    ON o.order_id = or.order_id