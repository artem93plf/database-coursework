CREATE OR REPLACE VIEW v_category_rating AS
SELECT t.category, COUNT(t.id) AS tickets_count, ROUND(AVG(tic.score), 2) AS avg_score
FROM tickets AS t 
LEFT JOIN ticket_ratings AS tic ON t.id = tic.ticket_id
GROUP BY t.category