# Olist E-Commerce Data Pipeline — Bronze Layer (`bronze` branch)

This branch implements the **Bronze (Staging)** layer of the **Olist Brazilian E-Commerce** Medallion Architecture pipeline using **dbt** and **Databricks (Delta Lake)**.

## Objective
Ingest the 9 raw Olist source tables from the [Kaggle dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) and standardize them into clean, typed, analytics-safe staging views (`stg_*`) without applying business-logic aggregations or joins.

## Scope & Architecture
* **Materialization:** `view` (lightweight, always reflects raw source state)
* **Schema:** `brazilian_olist.bronze`
* **Transformations:** Explicit data-type casting, string trimming, consistent casing normalization, and standardized column naming.

```text
Raw Olist Tables (9)
       │
       ▼
Bronze: stg_* (Views) ── Typing, trimming, casing normalization
```

## Models Included (9 Staging Views)
| Model | Source Table | Primary Focus |
| :--- | :--- | :--- |
| `stg_olist__customers` | `customers` | Cast IDs/ZIPs, normalize city & state strings. |
| `stg_olist__geolocation` | `geolocation` | Cast lat/lng coordinates and ZIP prefixes. |
| `stg_olist__sellers` | `sellers` | Cast seller IDs/ZIPs, normalize city & state strings. |
| `stg_olist__category_translations` | `product_category_name_translation` | Standardize Portuguese/English category names. |
| `stg_olist__products` | `products` | Cast physical dimensions, weight, and category names. |
| `stg_olist__orders` | `orders` | Cast order timestamps, normalize `order_status`. |
| `stg_olist__order_items` | `order_items` | Cast item keys, prices, freight values, and shipping limits. |
| `stg_olist__order_payments` | `order_payments` | Cast payment sequence, installments, type, and value. |
| `stg_olist__order_reviews` | `order_reviews` | Cast review IDs, scores, and timestamps. |

## How to Run Locally
```bash
# Run only the Bronze layer
dbt run --select bronze

# Validate staging views
dbt test --select bronze
```

## Next Branch
* **`silver`**: Adds deterministic deduplication, coordinate centroid aggregation, derived delivery flags/metrics, and an incremental `MERGE` pattern on `slv_orders`.
