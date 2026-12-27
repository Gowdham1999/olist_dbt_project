-- Deduplicating review id by making the composite key of order_id, review_id.
WITH ranked_payments AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY order_id, review_id
            ORDER BY review_creation_date DESC, review_answer_timestamp DESC
        ) AS row_num
    FROM {{ ref('stg_order_reviews') }}
)

SELECT
    order_id,
    review_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp,
    CURRENT_TIMESTAMP() silver_loaded_at
FROM ranked_payments
WHERE row_num = 1