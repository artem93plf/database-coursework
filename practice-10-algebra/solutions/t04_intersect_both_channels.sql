SELECT client_id
FROM online_requests
INTERSECT 
SELECT client_id
FROM office_requests
ORDER BY client_id