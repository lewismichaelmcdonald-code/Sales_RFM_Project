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
    -- Explicitly cast as INTEGER to ensure numerical sorting
    CAST(DENSE_RANK() OVER(ORDER BY recency ASC) AS INTEGER) AS r_rank,
    CAST(DENSE_RANK() OVER(ORDER BY frequency DESC) AS INTEGER) AS f_rank,
    CAST(DENSE_RANK() OVER(ORDER BY monetary DESC) AS INTEGER) AS m_rank
FROM rfm;

SELECT * FROM view_rfm_analysis

DROP VIEW view_rfm_analysis;