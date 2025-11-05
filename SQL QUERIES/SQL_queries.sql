-- Total revenue by region
SELECT region, SUM(revenue) AS total_revenue, COUNT(*) AS orders FROM sales_data GROUP BY region ORDER BY total_revenue DESC;

-- Revenue by month
SELECT substr(date,1,7) AS year_month, SUM(revenue) AS revenue FROM sales_data GROUP BY year_month ORDER BY year_month;

-- Top products
SELECT product, SUM(revenue) AS revenue, COUNT(*) AS orders FROM sales_data GROUP BY product ORDER BY revenue DESC LIMIT 10;
