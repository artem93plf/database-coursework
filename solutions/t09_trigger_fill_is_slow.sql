CREATE OR REPLACE FUNCTION set_ticket_rating_is_slow()
RETURNS TRIGGER AS $$
BEGIN
    NEW.is_slow := COALESCE(
        (SELECT minutes_spent > 60
         FROM tickets
         WHERE id = NEW.ticket_id),
        FALSE
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_ticket_rating_is_slow
BEFORE INSERT ON ticket_ratings
FOR EACH ROW 
EXECUTE FUNCTION set_ticket_rating_is_slow();

INSERT INTO ticket_ratings (ticket_id, score, comment)
VALUES 
  (905, 5, 'быстро помогли'),
  (906, 3, 'долго ждал'),
  (902, 4, NULL);