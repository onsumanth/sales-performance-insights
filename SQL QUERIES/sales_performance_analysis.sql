CREATE DATABASE sales_insights;
USE sales_insights;


CREATE TABLE sales_data (
  date DATE,
  product VARCHAR(50),
  region VARCHAR(20),
  qty INT,
  unit_price DECIMAL(10,2),
  revenue DECIMAL(12,2)
);


SELECT COUNT(*) FROM sales_data;

SELECT region, SUM(revenue) AS total_revenue
FROM sales_data
GROUP BY region
ORDER BY total_revenue DESC;


SELECT product, SUM(revenue) AS revenue
FROM sales_data
GROUP BY product
ORDER BY revenue DESC
LIMIT 10;



USE sales_insights;
SELECT COUNT(*) FROM sales_data;
SELECT * FROM sales_data LIMIT 5;









