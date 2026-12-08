CREATE TABLE pizza_sales (
    pizza_id INTEGER PRIMARY KEY,
    order_id INTEGER ,
    pizza_name_id TEXT ,
    quantity INTEGER ,
    order_date DATE ,
    order_time TIME ,
    unit_price NUMERIC(10,2),
    total_price NUMERIC(10,2) ,
    pizza_size VARCHAR(10),
    pizza_category VARCHAR(50),
    pizza_ingredients TEXT,
    pizza_name TEXT
);

copy pizza_sales(pizza_id,order_id,pizza_name_id, quantity, order_date, order_time, unit_price,total_price,pizza_size, pizza_category, pizza_ingredients,pizza_name)
from 'D:\WX22\Practise file\pizza_sales.csv'
delimiter ','
csv header ;

SELECT * FROM pizza_sales;

--PIZZA SALES SQL QUERIES
--A. KPI’s
--1. Total Revenue:

SELECT pizza_size,
SUM(total_price) as total_revnue
FROM pizza_sales
GROUP BY pizza_size;

--2. Average Order Value
SELECT pizza_name,
count(DISTINCT order_id) as total_orders,
ROUND(AVG(total_price),2) as total_avg_price
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_avg_price DESC;

--3. Total Pizzas Sold
SELECT
SUM(quantity) AS total_quantity
FROM pizza_sales;

--4. Total Orders
SELECT pizza_size,
COUNT(DISTINCT order_id) as total_orders
FROM pizza_sales
GROUP BY pizza_size;

--5. Average Pizzas Per Order
SELECT pizza_size,
ROUND(AVG(order_id),2) as total_orders
FROM pizza_sales
GROUP BY pizza_size
ORDER BY total_orders DESC;

SELECT * FROM pizza_sales;

--B. Visuals
--1.6 Daily Trend fSELECT pizza_name,
SELECT TO_CHAR( Order_date, 'DAY') AS order_day, 
COUNT(DISTINCT order_id) AS total_orders 
FROM pizza_sales
GROUP BY TO_CHAR( Order_date, 'DAY');

--7. Monthly Trend for Orders
SELECT TO_CHAR(order_date, 'Month') as month_name,
COUNT(DISTINCT order_id) as total_orders
FROM pizza_sales
GROUP BY TO_CHAR(order_date, 'Month');

--8. % of Sales by Pizza Category
SELECT pizza_category,
SUM(total_price) as total_sales
from pizza_sales
GROUP BY  pizza_category
ORDER BY total_sales DESC;

-9-- % of Sales by Pizza Size
SELECT pizza_size, 
CAST(SUM(total_price) AS DECIMAL(10,2)) as total_revenue,
CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) from pizza_sales) AS DECIMAL(10,2)) AS PCT FROM pizza_sales
GROUP BY pizza_size
ORDER BY pizza_size;

--10. Total Pizzas Sold by Pizza Category

SELECT  pizza_category, SUM(quantity) as Total_Quantity_Sold
FROM pizza_sales
WHERE EXTRACT(MONTH FROM order_date) = 1
GROUP BY  pizza_category
ORDER BY Total_Quantity_Sold DESC;


--11. Top 5 Pizzas by Revenue
SELECT pizza_name,
SUM(total_price) as total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue DESC
LIMIT 5;

12--. Bottom 5 Pizzas by Revenue
SELECT pizza_size,
SUM(total_price) as total_revenue
FROM pizza_sales
GROUP BY pizza_size
ORDER BY total_revenue ASC
LIMIT 5;

--13. Top 5 Pizzas by Quantity
SELECT pizza_name,
SUM(quantity) as total_quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_quantity DESC
LIMIT 5;

--14. Bottom 5 Pizzas by Quantity
SELECT pizza_name,
SUM(quantity) as total_quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_quantity ASC
LIMIT 5;

--15 Top 5 Pizzas by Total Orders
SELECT pizza_name,
COUNT(DISTINCT order_id) as top_5_orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY top_5_orders DESC
LIMIT 5;

--16. Bottom 5 Pizzas by Total Orders
SELECT pizza_name,
COUNT(DISTINCT order_id) as top_5_orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY top_5_orders ASC
LIMIT 5;

--17 TOP_5 CLASSIC PIZZA SLAES
SELECT pizza_name, 
COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
WHERE pizza_category = 'Classic'
GROUP BY pizza_name
ORDER BY Total_Orders ASC
LIMIT 5;

