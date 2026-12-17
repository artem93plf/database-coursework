SELECT full_name, city 
FROM clients
WHERE segment = 'premium' AND registered_on < '2026-06-01'
ORDER BY full_name