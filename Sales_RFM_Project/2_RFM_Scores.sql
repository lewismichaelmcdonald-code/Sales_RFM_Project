-- Step 1: Create RFT rankings
CREATE OR REPLACE VIEW view_rfm_analysis AS
WITH ref_date AS (
    SELECT DATE('2026-05-30') AS todays_date
),
rfm AS (
    SELECT
        CustomerID,
        (SELECT todays_date FROM ref_date) - MAX(OrderDate) AS recency,
        COUNT(*) AS frequency,
        SUM(OrderValue) AS monetary
    FROM all_sales_2025
    GROUP BY CustomerID
)
SELECT 
    *,
    CAST(DENSE_RANK() OVER(ORDER BY recency ASC) AS INTEGER) AS r_rank,
    CAST(DENSE_RANK() OVER(ORDER BY frequency DESC) AS INTEGER) AS f_rank,
    CAST(DENSE_RANK() OVER(ORDER BY monetary DESC) AS INTEGER) AS m_rank
FROM rfm;

-- Step 2: Scoring layer
CREATE OR REPLACE VIEW view_rfm_scores AS
SELECT 
    *,
    NTILE(10) OVER(ORDER BY r_rank DESC) as r_score,
    NTILE(10) OVER(ORDER BY f_rank DESC) as f_score,
    NTILE(10) OVER(ORDER BY m_rank DESC) as m_score
FROM
    view_rfm_analysis;

--Step 3: total scores
CREATE OR REPLACE VIEW view_total_scores AS
SELECT
    CustomerID,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    (r_score + f_score + m_score) AS rfm_total_score
FROM
    view_rfm_scores
ORDER BY
    rfm_total_score DESC;

--Step 4: Categorising customers on rfm score
CREATE OR REPLACE VIEW view_rfm_categories AS
SELECT
    *,
    CASE 
        WHEN rfm_total_score >= 25 THEN 'Champions'
        WHEN rfm_total_score >= 20 THEN 'Loyal Customers'
        WHEN rfm_total_score >= 15 THEN 'Potential Loyalists'
        WHEN rfm_total_score >= 10 THEN 'Needs Attention'
        ELSE 'At Risk'
    END AS customer_segment
FROM
    view_total_scores;
