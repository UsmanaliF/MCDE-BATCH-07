----FINAL TEST 
----MCDE BATCH 07
----ROLL_NO 918998

---Q1
USE BikeStores;
SELECT
product_name,
model_year,
list_price
FROM production.products
WHERE list_price BETWEEN 500 AND 2000
AND model_year IN (2017, 2018) AND
product_name NOT LIKE '%Frame%'
ORDER BY list_price DESC
OFFSET 10 ROWS FETCH NEXT 10 ROWS ONLY;


---Q2
SELECT 
order_id,
store_id,
required_date,
order_status
FROM sales.orders
WHERE shipped_date IS NULL
ORDER BY order_date;


---Q3

---P1
SELECT
o.order_id,
o.order_date,
c.first_name + ' ' + c.last_name AS cust_full_name,
s.store_name,
st.first_name + ' ' + st.last_name AS staff_full_name
FROM sales.orders AS o
INNER JOIN sales.customers AS c 
ON o.customer_id = c.customer_id
INNER JOIN sales.stores AS s
ON s.store_id = st.store_id;

---Q4

WITH 
SELECT 
brand_name,
COUNT(product_id) AS product_count,
AVG(list_price) AS avg_price,
FROM production.products AS p 
INNER JOIN production.brands AS b
ON p.brand_id = b.brand_id
GROUP BY brand_name)








----Q5
----
SELECT
s.store_name,
year(o.order_date) AS order_year
COUNT DISTINCT(o.order_id) 
FROM sales.orders AS o
INNER JOIN sales.order_items AS oi
ON o.order_id = oi.order_id






----Q6
----
SELECT
c.category_id,
c.category_name
WHERE AVG(p.list_price) AS avglistprice
FROM production.categories AS c
INNER JOIN production.products AS p



----Q7
----
CREATE VIEW sales.vw_order_line_revenue 

order_id,
order_date,
order_status,
store_id,
staff_id,
product_id,
(quantity * list_price *(1 - discount)) AS line_revenue


--Q8

---
---
SELECT 
p.product_id,
SUM (p.list_price) OVER (PARTITION BY category_id ) AS net_revenue
FROM production.products AS p 
INNER JOIN sales.order_items AS oi
ON oi.product_id = p.product_id
ORDER BY p.list_price DESC
OFFSET 0 ROWS FETCH NEXT 3 ROWS ONLY
);