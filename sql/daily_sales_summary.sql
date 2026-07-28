DROP TABLE IF EXISTS monthly_sales_summary;

CREATE TABLE monthly_sales_summary AS
SELECT
    transaction_month,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(total_amount)::numeric, 2) AS total_revenue,
    ROUND(AVG(total_amount)::numeric, 2) AS average_transaction_amount
FROM clean_retail_transactions
GROUP BY transaction_month
ORDER BY transaction_month;