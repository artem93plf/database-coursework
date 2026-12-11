CREATE OR REPLACE FUNCTION log_ticket_status_change()
RETURNS TRIGGER AS $$
BEGIN 
  INSERT INTO ticket_log (ticket_id, old_status, new_status, operation)
  VALUES (NEW.id, OLD.status, NEW.status, 'U');

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_ticket_status_change
AFTER UPDATE ON tickets
FOR EACH ROW 
EXECUTE FUNCTION log_ticket_status_change();

UPDATE tickets
SET status = 'closed'
WHERE status = 'in_progress';