-- View All Data
USE StudentSnackStore;
SELECT * 
FROM snack_sales;

-- Total Revenue
SELECT SUM(revenue) AS total_revenue
FROM snack_sales;

-- Find Total Items Sold
SELECT SUM(quantity) AS total_items_sold
FROM snack_sales;

-- Top-Selling Products
SELECT product, SUM(quantity) AS total_sold
FROM snack_sales
GROUP BY product
ORDER BY total_sold DESC;

-- Products That Made The Most Money
SELECT product, SUM(revenue) AS total_revenue
FROM snack_sales
GROUP BY product
ORDER BY total_revenue DESC;

-- Highest-Spending Students
SELECT student_name, SUM(revenue) AS amount_spent
FROM snack_sales
GROUP BY student_name
ORDER BY amount_spent DESC;

-- Daily Sales Trend
SELECT sale_date, SUM(revenue) AS daily_revenue
FROM snack_sales
GROUP BY sale_date
ORDER BY sale_date;

-- Sales By Category
SELECT category, SUM(revenue) AS total_revenue
FROM snack_sales
GROUP BY category
ORDER BY total_revenue DESC;

-- Cash vs Card Sales
SELECT payment_method, COUNT(*) AS number_of_sales, SUM(revenue) AS total_revenue
FROM snack_sales
GROUP BY payment_method;