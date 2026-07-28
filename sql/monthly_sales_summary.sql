DROP TABLE IF EXISTS category_sales_summary;

CREATE TABLE category_sales_summary AS
SELECT
    product_category,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(total_amount)::numeric, 2) AS total_revenue,
    ROUND(AVG(total_amount)::numeric, 2) AS average_transaction_amount,
    ROUND(AVG(discount_applied_percent)::numeric, 2) AS average_discount_percent
FROM clean_retail_transactions
GROUP BY product_category
ORDER BY total_revenue DESC;