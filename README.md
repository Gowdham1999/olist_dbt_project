# Olist E-Commerce Data Pipeline — Gold Layer (`gold` branch)

This branch completes the **Olist Brazilian E-Commerce** Medallion Architecture pipeline by building the **Gold** layer (Star Schema + Business Mart) on top of **`bronze`** and **`silver`** using **dbt** and **Databricks (Delta Lake)**.

## Objective
Deliver analytics-ready, BI-optimized **dimensions**, **fact tables**, and an operational **Fulfillment KPI Data Mart** with surrogate keys, referential integrity tests, and fan-out-safe metric calculations.

## Architecture Overview
```text
Raw Olist Tables (9)
       │
       ▼
Bronze: stg_* (Views)            ── Typing, trimming, normalization
       │
       ▼
Silver: slv_* (Delta Tables)     ── Dedup, business logic, incremental MERGE
       │
       ▼
Gold: dim_* & fct_* (Tables)     ── Star Schema (Surrogate keys, explicit grain)
       │
       ▼
Gold Mart: mart_fulfillment_kpis ── Aggregated Seller SLA & Revenue KPIs
```

## Models Included

### Dimensions (`dim_*`)
* **`dim_customers`** (`customer_id`) — Surrogate key `customer_sk` + location attributes; documents `customer_unique_id` for repeat-buyer analysis.
* **`dim_sellers`** (`seller_id`) — Surrogate key `seller_sk` + seller city/state/ZIP.
* **`dim_products`** (`product_id`) — Surrogate key `product_sk`, Portuguese & English categories, physical dimensions, weight, volume, and translation flag.
* **`dim_geography`** (ZIP code prefix) — Surrogate key `geography_sk` + centroid lat/lng and raw coordinate count.
* **`dim_date`** (`date_key`) — Calendar dimension covering order history with year, quarter, month, week, day-of-week, and weekend flags.

### Facts (`fct_*`)
* **`fct_orders`** (`order_id`) — Order-grain fact table combining orders with pre-aggregated payments, items, and reviews. Preserves canceled/unavailable orders via `LEFT JOIN`s.
* **`fct_order_items`** (`(order_id, order_item_id)`) — Granular line-item fact table linking products, sellers, customers, and shipping limit dates with `price`, `freight_value`, and `total_item_value`.

### Business Mart (`mart_*`)
* **`mart_fulfillment_kpis`** (`seller_id` + location) — Pre-aggregates seller fulfillment performance using an order-level CTE to prevent multi-item fan-out:
  * `delivered_order_count`
  * `on_time_delivery_rate` (`delivery_vs_estimated_days <= 0` over valid delivered orders)
  * `avg_actual_delivery_days`
  * `avg_review_score`
  * `total_fulfilled_revenue` (delivered `total_item_value`)

## Key Engineering Decisions
* **Preventing Fan-Out Traps:** Multi-item orders are pre-aggregated to `(seller_sk, order_id)` inside `mart_fulfillment_kpis` before computing averages and on-time rates.
* **Dimensions vs. Facts Separation:** Physical product specs (length, width, height, weight, volume) live in `dim_products` to avoid duplicating descriptive attributes across `fct_order_items`.
* **Order Preservation:** Canceled and itemless orders are preserved through `slv_orders` and `fct_orders` so row counts reconcile across layers.

## How to Run Locally
```bash
# Build and test the full pipeline end-to-end
dbt build

# Or run Gold specifically
dbt run --select gold
dbt test --select gold

# Generate and view dbt lineage docs
dbt docs generate
dbt docs serve
```
