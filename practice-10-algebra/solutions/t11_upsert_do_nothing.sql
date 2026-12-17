INSERT INTO client_scores (client_id, score, checked_on)
VALUES
    (900, 500, '2026-12-08'),
    (901, 500, '2026-12-08'),
    (902, 500, '2026-12-08')
ON CONFLICT (client_id) DO NOTHING;