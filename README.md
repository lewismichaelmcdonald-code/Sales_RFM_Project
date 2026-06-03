# Sales RFM Customer Segmentation

Customer segmentation project using RFM (Recency, Frequency, Monetary) analysis to identify key customer groups from 2025 sales data and support more targeted marketing strategies.

---

## Dashboard Preview

![RFM Dashboard](Sales_RFM_Project/RFM_Dashboard.png)

---

## Project Overview

12 months of raw sales data are loaded into a PostgreSQL database, consolidated into a single master table, and then scored using an RFM model. The resulting customer segments are visualised in an interactive Power BI dashboard.

**Key results from the dataset:**
- 499 total customers
- £633.48K total revenue
- £52.79 average order value
- Average RFM score of 16.47

---

## Tech Stack

- **PostgreSQL** — database creation, data loading, and RFM analysis
- **Power BI** — connected directly to PostgreSQL for interactive visualisation

---

## How It Works

### 1. Database Setup

A `sales2025` PostgreSQL database is created with 12 monthly tables (`sales202501` through `sales202512`), each sharing the same schema:

| Column | Type |
|---|---|
| OrderID | VARCHAR (PK) |
| CustomerID | VARCHAR |
| OrderDate | DATE |
| ProductType | ENUM |
| OrderValue | NUMERIC |

Products are constrained to an ENUM type covering: `Business Card`, `Photo Book`, `Calendar`, `Poster`, and `Canvas Print`.

### 2. Data Loading

Each monthly CSV is loaded into its corresponding table using PostgreSQL's `COPY` command.

### 3. Consolidation

The 12 monthly tables are combined into a single `all_sales_2025` master table using `UNION ALL`, making downstream queries simpler.

### 4. RFM Scoring

RFM analysis is built across four SQL views:

| View | Purpose |
|---|---|
| `view_rfm_analysis` | Calculates raw recency (days since last order), frequency (order count), and monetary (total spend) per customer, then ranks each dimension with `DENSE_RANK` |
| `view_rfm_scores` | Converts ranks into 1–10 scores using `NTILE(10)` |
| `view_total_scores` | Sums the three scores into a single `rfm_total_score` |
| `view_rfm_categories` | Assigns each customer to a named segment based on their total score |

**Segmentation thresholds:**

| RFM Total Score | Segment |
|---|---|
| 25–30 | Champions |
| 20–24 | Loyal Customers |
| 15–19 | Potential Loyalists |
| 10–14 | Needs Attention |
| < 10 | At Risk |

### 5. Visualisation

Power BI connects directly to the PostgreSQL database and pulls from the final `view_rfm_categories` view. The dashboard includes:

- KPI cards (total customers, revenue, avg order value, avg RFM score)
- Segment filter slicer
- Donut chart of customer distribution by segment
- Treemap of revenue by segment
- Customer-level table with RFM scores and segments
- Scatter plot of customer behaviour (Recency vs Frequency)

![RFM Dashboard](Sales_RFM_Project/RFM_Dashboard.png)