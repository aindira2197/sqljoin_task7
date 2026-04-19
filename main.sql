SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count 
FROM customers c 
LEFT JOIN orders o ON c.customer_id = o.customer_id 
GROUP BY c.customer_id, c.customer_name 
ORDER BY order_count DESC;

SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count 
FROM customers c 
LEFT JOIN orders o ON c.customer_id = o.customer_id 
WHERE o.order_date > '2020-01-01' 
GROUP BY c.customer_id, c.customer_name 
ORDER BY order_count DESC;

SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count, SUM(oi.quantity * p.unit_price) AS total_cost 
FROM customers c 
LEFT JOIN orders o ON c.customer_id = o.customer_id 
LEFT JOIN order_items oi ON o.order_id = oi.order_id 
LEFT JOIN products p ON oi.product_id = p.product_id 
GROUP BY c.customer_id, c.customer_name 
ORDER BY total_cost DESC;

SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count, SUM(oi.quantity * p.unit_price) AS total_cost, 
COUNT(CASE WHEN o.order_date > '2020-01-01' THEN o.order_id END) AS recent_order_count 
FROM customers c 
LEFT JOIN orders o ON c.customer_id = o.customer_id 
LEFT JOIN order_items oi ON o.order_id = oi.order_id 
LEFT JOIN products p ON oi.product_id = p.product_id 
GROUP BY c.customer_id, c.customer_name 
ORDER BY total_cost DESC;

SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count, SUM(oi.quantity * p.unit_price) AS total_cost, 
COUNT(CASE WHEN o.order_date > '2020-01-01' THEN o.order_id END) AS recent_order_count, 
AVG(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS avg_order_cost 
FROM customers c 
LEFT JOIN orders o ON c.customer_id = o.customer_id 
LEFT JOIN order_items oi ON o.order_id = oi.order_id 
LEFT JOIN products p ON oi.product_id = p.product_id 
GROUP BY c.customer_id, c.customer_name 
ORDER BY total_cost DESC;

SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count, SUM(oi.quantity * p.unit_price) AS total_cost, 
COUNT(CASE WHEN o.order_date > '2020-01-01' THEN o.order_id END) AS recent_order_count, 
AVG(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS avg_order_cost, 
MAX(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS max_order_cost 
FROM customers c 
LEFT JOIN orders o ON c.customer_id = o.customer_id 
LEFT JOIN order_items oi ON o.order_id = oi.order_id 
LEFT JOIN products p ON oi.product_id = p.product_id 
GROUP BY c.customer_id, c.customer_name 
ORDER BY total_cost DESC;

SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count, SUM(oi.quantity * p.unit_price) AS total_cost, 
COUNT(CASE WHEN o.order_date > '2020-01-01' THEN o.order_id END) AS recent_order_count, 
AVG(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS avg_order_cost, 
MAX(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS max_order_cost, 
MIN(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS min_order_cost 
FROM customers c 
LEFT JOIN orders o ON c.customer_id = o.customer_id 
LEFT JOIN order_items oi ON o.order_id = oi.order_id 
LEFT JOIN products p ON oi.product_id = p.product_id 
GROUP BY c.customer_id, c.customer_name 
ORDER BY total_cost DESC;

SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count, SUM(oi.quantity * p.unit_price) AS total_cost, 
COUNT(CASE WHEN o.order_date > '2020-01-01' THEN o.order_id END) AS recent_order_count, 
AVG(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS avg_order_cost, 
MAX(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS max_order_cost, 
MIN(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS min_order_cost, 
COUNT(DISTINCT o.order_id) AS distinct_order_count 
FROM customers c 
LEFT JOIN orders o ON c.customer_id = o.customer_id 
LEFT JOIN order_items oi ON o.order_id = oi.order_id 
LEFT JOIN products p ON oi.product_id = p.product_id 
GROUP BY c.customer_id, c.customer_name 
ORDER BY total_cost DESC;

SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count, SUM(oi.quantity * p.unit_price) AS total_cost, 
COUNT(CASE WHEN o.order_date > '2020-01-01' THEN o.order_id END) AS recent_order_count, 
AVG(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS avg_order_cost, 
MAX(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS max_order_cost, 
MIN(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS min_order_cost, 
COUNT(DISTINCT o.order_id) AS distinct_order_count, 
SUM(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS recent_order_total 
FROM customers c 
LEFT JOIN orders o ON c.customer_id = o.customer_id 
LEFT JOIN order_items oi ON o.order_id = oi.order_id 
LEFT JOIN products p ON oi.product_id = p.product_id 
GROUP BY c.customer_id, c.customer_name 
ORDER BY total_cost DESC;

SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count, SUM(oi.quantity * p.unit_price) AS total_cost, 
COUNT(CASE WHEN o.order_date > '2020-01-01' THEN o.order_id END) AS recent_order_count, 
AVG(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS avg_order_cost, 
MAX(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS max_order_cost, 
MIN(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS min_order_cost, 
COUNT(DISTINCT o.order_id) AS distinct_order_count, 
SUM(CASE WHEN o.order_date > '2020-01-01' THEN oi.quantity * p.unit_price END) AS recent_order_total, 
COUNT(CASE WHEN o.order_date < '2020-01-01' THEN o.order_id END) AS old_order_count 
FROM customers c 
LEFT JOIN orders o ON c.customer_id = o.customer_id 
LEFT JOIN order_items oi ON o.order_id = oi.order_id 
LEFT JOIN products p ON oi.product_id = p.product_id 
GROUP BY c.customer_id, c.customer_name 
ORDER BY total_cost DESC;