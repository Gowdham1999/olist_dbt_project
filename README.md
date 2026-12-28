# Olist E-Commerce Data Pipeline — Silver Layer (`silver` branch)

This branch builds on **`bronze`** to implement the **Silver** layer of the **Olist Brazilian E-Commerce** Medallion Architecture pipeline using **dbt** and **Databricks (Delta Lake)**.

## Objective
Transform standardized Bronze staging views into deduplicated, conformed **Delta tables** (`slv_*`) with explicit grain guarantees, enriched lookups, derived business flags/metrics, and an incremental `MERGE` workflow.

## Scope & Architecture
* **Materialization:** `table` (Delta Lake), with `incremental` (`merge`) on `slv_orders`
* **Schema:** `brazilian_olist.silver`
* **Key Patterns:** Deterministic `ROW_NUMBER()` / `QUALIFY` deduplication, coordinate filtering & centroid aggregation, lookup enrichment, and `is_incremental()` batch testing via `--vars`.

```text
Raw Olist Tables (9)
       │
       ▼
Bronze: stg_* (Views)        ── Typing, trimming, normalization
       │
       ▼
Silver: slv_* (Delta Tables) ── Dedup, business logic, incremental MERGE
```

## Models Included (9 Silver Tables)
| Model | Grain | Key Transformations |
| :--- | :--- | :--- |
| `slv_customers` | `customer_id` | Deduplicated; retains both `customer_id` and `customer_unique_id` (repeat-buyer key). |
| `slv_geolocation` | `geolocation_zip_code_prefix` | Filters invalid coordinates; collapses to 1 row per ZIP prefix via average lat/lng centroid. |
| `slv_sellers` | `seller_id` | Deterministic deduplication with location attributes. |
| `slv_category_translations` | `product_category_name` | Enforces 1:1 lookup grain for product joins. |
| `slv_products` | `product_id` | Left joins English translations (`'unknown'` fallback), adds `has_category_translation` and `product_volume_cm3`. |
| `slv_orders` | `order_id` | **Incremental (`merge`)**; retains canceled/itemless orders; derives `is_delivered`, `is_canceled`, `delivery_days_actual`, `delivery_vs_estimated_days`. |
| `slv_order_items` | `(order_id, order_item_id)` | Deduplicated; derives `total_item_value = price + freight_value`. |
| `slv_order_payments` | `(order_id, payment_sequential)` | Enforces composite grain while retaining payment type, installments, and value. |
| `slv_order_reviews` | `review_id` | Deduplicated by latest creation/answer timestamps; cleans newline/whitespace artifacts in comments. |

## Testing & Incremental Verification
```bash
# Run and test Bronze + Silver
dbt run --select silver
dbt test --select silver

# Simulate incremental MERGE batches on slv_orders
dbt run --select slv_orders --vars '{"max_purchase_ts": "2017-06-01 00:00:00"}'
dbt run --select slv_orders --vars '{"max_purchase_ts": "2017-12-01 00:00:00"}'
dbt run --select slv_orders --vars '{"max_purchase_ts": "2017-12-01 00:00:00"}' # idempotency check
dbt run --select slv_orders --full-refresh
dbt run --select slv_orders
```

## Next Branch
* **`gold`**: Builds the dimensional Star Schema (`dim_*`, `fct_*`) and the seller fulfillment KPI data mart (`mart_fulfillment_kpis`).
