SELECT id, title, price, created_at
FROM products
WHERE status = 'published' AND price >= 5000
ORDER BY created_at DESC, id