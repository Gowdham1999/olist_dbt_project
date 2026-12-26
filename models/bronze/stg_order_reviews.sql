SELECT 
    CAST(order_id AS STRING) order_id,
    CAST(review_id AS STRING) review_id,
    CAST(review_score AS INT) review_score,
    TRIM(review_comment_title) review_comment_title,
    TRIM(review_comment_message) review_comment_message,
    CAST(review_creation_date AS TIMESTAMP) review_creation_date,
    CAST(review_answer_timestamp AS TIMESTAMP) review_answer_timestamp,
    CURRENT_TIMESTAMP() bronze_loaded_at
FROM {{source('sources', 'olist_order_reviews')}}