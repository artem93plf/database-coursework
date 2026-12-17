SELECT client_id
FROM online_requests
EXCEPT
SELECT client_id
FROM office_requests
ORDER BY client_id