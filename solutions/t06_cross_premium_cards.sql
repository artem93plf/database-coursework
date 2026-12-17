SELECT c.full_name, p.title 
FROM clients AS c
CROSS JOIN products AS p
WHERE c.segment = 'premium' AND p.kind = 'card'
ORDER BY c.full_name, p.title