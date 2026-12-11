UPDATE operations 
SET status = 'failed'
WHERE status = 'retry' AND attempts >= 3