SELECT id, card_id, amount, created_at
FROM operations
WHERE status = 'conflict'
ORDER BY created_at, id