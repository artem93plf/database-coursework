SELECT
    c.mask,
    SUM(o.attempts) AS attempts_total
FROM cards AS c
JOIN operations AS o ON c.id = o.card_id
WHERE o.status IN ('conflict', 'retry')
GROUP BY c.id, c.mask
HAVING SUM(o.attempts) > 5;