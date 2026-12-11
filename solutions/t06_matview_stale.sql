REFRESH MATERIALIZED VIEW mv_category_tickets;
INSERT INTO tickets (operator_id, subject, category, priority, status, minutes_spent, created_at)
VALUES(900, 'Карта не пришла', 'Карты', 'high', 'new', 0, '2026-11-20 10:00:00')