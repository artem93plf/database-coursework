SELECT c.full_name, o.amount 
FROM (
  SELECT client_id, amount
  FROM online_requests
  WHERE amount >= 100000) AS o
JOIN clients AS c ON c.id = o.client_id
ORDER BY o.amount DESC, c.full_name