INSERT INTO client_scores (client_id, score, checked_on)
VALUES
    (900, 700, '2026-12-08'),
    (901, 700, '2026-12-08'),
    (902, 700, '2026-12-08')
ON CONFLICT (client_id) DO UPDATE
SET score = EXCLUDED.score,
    checked_on = EXCLUDED.checked_on;