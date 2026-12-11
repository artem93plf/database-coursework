CREATE OR REPLACE FUNCTION log_ticket_update_row()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO ticket_log (ticket_id, old_status, new_status, operation)
  VALUES (OLD.id, OLD.status, NULL, 'D');

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_ticket_update_row
AFTER DELETE ON tickets 
FOR EACH ROW 
EXECUTE FUNCTION log_ticket_update_row();

DELETE FROM tickets
WHERE status = 'closed';