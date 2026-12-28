WITH date_spine AS (
    SELECT
        EXPLODE(
            SEQUENCE(
                DATE('2016-01-01'),
                DATE('2020-12-31'),
                INTERVAL 1 DAY
            )
        ) AS date_day
)
SELECT
    CAST(DATE_FORMAT(date_day, 'yyyyMMdd') AS INT) AS date_key,
    date_day,
    YEAR(date_day) AS year,
    QUARTER(date_day) AS quarter,
    MONTH(date_day) AS month,
    DATE_FORMAT(date_day, 'MMMM') AS month_name,
    WEEKOFYEAR(date_day) AS week_of_year,
    DAYOFMONTH(date_day) AS day_of_month,
    DAYOFWEEK(date_day) AS day_of_week,
    CASE
        WHEN DAYOFWEEK(date_day) IN (1, 7) THEN TRUE
        ELSE FALSE
    END AS is_weekend,
    CURRENT_TIMESTAMP() gold_loaded_at
FROM date_spine