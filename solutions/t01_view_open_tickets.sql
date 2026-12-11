CREATE OR REPLACE VIEW v_open_tickets AS
SELECT id, subject, priority 
FROM tickets
WHERE status = 'new' OR status = 'in_progress'