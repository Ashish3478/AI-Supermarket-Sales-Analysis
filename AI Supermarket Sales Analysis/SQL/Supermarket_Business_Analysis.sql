
-- AI-POWERED SUPERMARKET SALES ANALYSIS
-- PHASE 4: MYSQL BUSINESS ANALYSIS

USE supermarket_db;


-- 1. OVERALL SALES ANALYSIS

SELECT
    COUNT(DISTINCT invoice_id) AS total_transactions,
    SUM(total) AS total_revenue,
    AVG(total) AS average_sales,
    SUM(quantity) AS total_quantity_sold,
    SUM(gross_income) AS total_gross_income
FROM supermarket_sales;


-- 2. BRANCH-WISE SALES ANALYSIS

SELECT
    branch,
    city,
    COUNT(DISTINCT invoice_id) AS total_transactions,
    SUM(total) AS total_sales,
    SUM(gross_income) AS gross_income
FROM supermarket_sales
GROUP BY branch, city
ORDER BY total_sales DESC;


-- 3. PRODUCT LINE ANALYSIS

SELECT
    product_line,
    SUM(quantity) AS total_quantity,
    SUM(total) AS total_sales,
    SUM(gross_income) AS gross_income
FROM supermarket_sales
GROUP BY product_line
ORDER BY total_sales DESC;


-- 4. CUSTOMER TYPE ANALYSIS

SELECT
    customer_type,
    COUNT(DISTINCT invoice_id) AS total_transactions,
    SUM(total) AS total_spending,
    AVG(total) AS average_spending
FROM supermarket_sales
GROUP BY customer_type
ORDER BY total_spending DESC;


-- 5. PAYMENT METHOD ANALYSIS

SELECT
    payment,
    COUNT(*) AS total_transactions,
    SUM(total) AS total_sales
FROM supermarket_sales
GROUP BY payment
ORDER BY total_transactions DESC;


-- 6. GENDER-WISE SALES ANALYSIS

SELECT
    gender,
    COUNT(DISTINCT invoice_id) AS total_transactions,
    SUM(total) AS total_sales,
    AVG(total) AS average_sales
FROM supermarket_sales
GROUP BY gender
ORDER BY total_sales DESC;


-- 7. TIME-WISE SALES ANALYSIS

SELECT
    CASE
        WHEN HOUR(sales_time) < 12 THEN 'Morning'
        WHEN HOUR(sales_time) < 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS time_period,
    COUNT(*) AS total_transactions,
    SUM(total) AS total_sales
FROM supermarket_sales
GROUP BY time_period
ORDER BY total_sales DESC;


-- 8. CUSTOMER RATING ANALYSIS

SELECT
    branch,
    ROUND(AVG(rating), 2) AS average_rating,
    MIN(rating) AS minimum_rating,
    MAX(rating) AS maximum_rating,
    COUNT(*) AS total_ratings
FROM supermarket_sales
GROUP BY branch
ORDER BY average_rating DESC;


-- 9. DAILY SALES ANALYSIS

SELECT
    sales_date,
    COUNT(DISTINCT invoice_id) AS total_transactions,
    SUM(total) AS daily_sales,
    SUM(quantity) AS daily_quantity
FROM supermarket_sales
GROUP BY sales_date
ORDER BY sales_date;


-- 10. GROSS INCOME ANALYSIS

SELECT
    branch,
    product_line,
    SUM(gross_income) AS total_gross_income,
    AVG(gross_income) AS average_gross_income
FROM supermarket_sales
GROUP BY branch, product_line
ORDER BY total_gross_income DESC;

