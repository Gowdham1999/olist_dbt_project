WITH ranked_payments AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY order_id, payment_sequential
            ORDER BY payment_value DESC
        ) AS row_num
    FROM {{ ref('stg_order_payments') }}
)

SELECT
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value,
    CURRENT_TIMESTAMP() silver_loaded_at
FROM ranked_payments
WHERE row_num = 1