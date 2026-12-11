DELETE FROM operations 
WHERE status = 'failed' AND created_at < '2026-01-01 00:00:00'