WITH premium_clients AS (
    SELECT id, full_name
    FROM clients
    WHERE segment = 'premium'
)
SELECT c.full_name, r.office, r.amount
FROM premium_clients AS c
JOIN office_requests AS r ON r.client_id = c.id
ORDER BY c.full_name ASC, r.amount ASC;