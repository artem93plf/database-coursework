CREATE OR REPLACE FUNCTION check_operator_active()
RETURNS TRIGGER AS $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM tickets AS t
        JOIN operators AS o ON t.operator_id = o.id
        WHERE t.id = NEW.ticket_id
          AND o.is_active = FALSE
    ) THEN
        RETURN NULL;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_check_operator_active
BEFORE UPDATE ON ticket_ratings
FOR EACH ROW
EXECUTE FUNCTION check_operator_active();

UPDATE ticket_ratings
SET score = 1;