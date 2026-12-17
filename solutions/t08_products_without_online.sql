SELECT p.title 
FROM products AS p 
LEFT JOIN online_requests AS o ON o.product_id = p.id 
WHERE o.product_id IS NULL
ORDER BY title