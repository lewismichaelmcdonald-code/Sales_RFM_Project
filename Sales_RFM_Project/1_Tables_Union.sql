-- 12 tables with identical structure, creating a master table with UNION ALL for simpler querying.

CREATE TABLE all_sales_2025 AS (
    SELECT * FROM sales202501
    UNION ALL
    SELECT * FROM sales202502
    UNION ALL
    SELECT * FROM sales202503
    UNION ALL
    SELECT * FROM sales202504
    UNION ALL
    SELECT * FROM sales202505
    UNION ALL
    SELECT * FROM sales202506
    UNION ALL
    SELECT * FROM sales202507
    UNION ALL
    SELECT * FROM sales202508
    UNION ALL
    SELECT * FROM sales202509
    UNION ALL
    SELECT * FROM sales202510
    UNION ALL
    SELECT * FROM sales202511
    UNION ALL
    SELECT * FROM sales202512
);

--Check append worked properly
SELECT *
FROM all_sales_2025;