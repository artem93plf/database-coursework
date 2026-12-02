SELECT p.category AS category, COUNT(o.id) AS orders_count, SUM(o.amount) AS total_amount
FROM orders AS o 
JOIN products AS p ON o.product_id = p.id
WHERE o.status = 'paid'
GROUP BY p.category
HAVING COUNT(o.id) >= 2