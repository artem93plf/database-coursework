CREATE UNIQUE INDEX idx_ticket_log_closed
ON ticket_log (ticket_id)
WHERE new_status = 'closed';