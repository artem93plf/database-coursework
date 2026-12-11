SELECT s.title AS seller_title, p.title AS product_title, p.price AS price
FROM products AS p
JOIN sellers AS s ON p.seller_id = s.id 
WHERE s.is_verified = true AND p.status = 'published'
ORDER BY price DESC, product_title