WITH seller_orders AS (
    SELECT
        oi.seller_sk,
        oi.order_id,
        o.is_delivered,
        o.delivery_vs_estimated_days,
        o.delivery_days_actual,
        o.latest_review_score,
        SUM(oi.total_item_value) AS seller_order_value
    FROM {{ ref('fct_order_items') }} oi
    INNER JOIN {{ ref('fct_orders') }} o
        ON oi.order_id = o.order_id
    GROUP BY
        oi.seller_sk,
        oi.order_id,
        o.is_delivered,
        o.delivery_vs_estimated_days,
        o.delivery_days_actual,
        o.latest_review_score
)
SELECT
    s.seller_id,
    s.seller_zip_code_prefix,
    s.seller_city,
    s.seller_state,
    COUNT(DISTINCT CASE WHEN so.is_delivered THEN so.order_id END) AS delivered_order_count,
    ROUND(
        COUNT(DISTINCT CASE
            WHEN so.is_delivered AND so.delivery_vs_estimated_days <= 0
            THEN so.order_id
        END) * 1.0
        / NULLIF(
            COUNT(DISTINCT CASE
                WHEN so.is_delivered AND so.delivery_vs_estimated_days IS NOT NULL
                THEN so.order_id
            END),
            0
        ),
        4
    ) AS on_time_delivery_rate,
    ROUND(AVG(CASE WHEN so.is_delivered THEN so.delivery_days_actual END), 2) AS avg_actual_delivery_days,
    ROUND(AVG(CASE WHEN so.is_delivered THEN so.latest_review_score END), 2) AS avg_review_score,
    ROUND(SUM(CASE WHEN so.is_delivered THEN so.seller_order_value ELSE 0 END), 2) AS total_fulfilled_revenue,
    CURRENT_TIMESTAMP() AS gold_loaded_at
FROM {{ ref('dim_sellers') }} s
LEFT JOIN seller_orders so
    ON s.seller_sk = so.seller_sk
GROUP BY
    s.seller_id,
    s.seller_zip_code_prefix,
    s.seller_city,
    s.seller_state