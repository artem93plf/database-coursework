SELECT c.full_name, p.title, o.amount
FROM online_requests AS o
JOIN clients AS c ON o.client_id = c.id 
JOIN products AS p ON o.product_id = p.id 
WHERE o.amount > 50000 
ORDER BY o.amount DESC, c.full_name