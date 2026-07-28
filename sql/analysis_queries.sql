
-- 1. Overall Sales Performance
SELECT
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(total_amount)::numeric, 2) AS total_revenue,
    ROUND(AVG(total_amount)::numeric, 2) AS average_transaction_amount
FROM clean_retail_transactions;


-- 2. Monthly Sales Performance
SELECT
    transaction_month,
    total_transactions,
    total_quantity_sold,
    total_revenue,
    average_transaction_amount
FROM monthly_sales_summary
ORDER BY total_revenue DESC;


-- 3. Product Category Performance
SELECT
    product_category,
    total_transactions,
    total_quantity_sold,
    total_revenue,
    average_transaction_amount,
    average_discount_percent
FROM category_sales_summary
ORDER BY total_revenue DESC;


-- 4. Payment Method Performance
SELECT
    payment_method,
    total_transactions,
    total_quantity_sold,
    total_revenue,
    average_transaction_amount
FROM payment_method_summary
ORDER BY total_revenue DESC;


-- 5. Top 10 Sales Days
SELECT
    transaction_date_only,
    total_transactions,
    total_quantity_sold,
    total_revenue,
    average_transaction_amount
FROM daily_sales_summary
ORDER BY total_revenue DESC
LIMIT 10;


-- 6. Lowest 10 Sales Days
SELECT
    transaction_date_only,
    total_transactions,
    total_quantity_sold,
    total_revenue,
    average_transaction_amount
FROM daily_sales_summary
ORDER BY total_revenue ASC
LIMIT 10;


-- 7. Store State Performance
SELECT
    store_state,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(total_amount)::numeric, 2) AS total_revenue,
    ROUND(AVG(total_amount)::numeric, 2) AS average_transaction_amount
FROM clean_retail_transactions
WHERE store_state <> 'unknown'
GROUP BY store_state
ORDER BY total_revenue DESC
LIMIT 10;


-- 8. Discount Analysis by Product Category
SELECT
    product_category,
    ROUND(AVG(discount_applied_percent)::numeric, 2) AS average_discount_percent,
    ROUND(SUM(total_amount)::numeric, 2) AS total_revenue,
    COUNT(*) AS total_transactions
FROM clean_retail_transactions
GROUP BY product_category
ORDER BY average_discount_percent DESC;

