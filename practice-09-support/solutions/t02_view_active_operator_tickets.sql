CREATE OR REPLACE VIEW v_ticket_operator AS 
SELECT t.id AS ticket_id, t.subject, o.full_name AS operator_name, o.team 
FROM tickets AS t
JOIN operators AS o ON o.id = t.operator_id
WHERE o.is_active = true