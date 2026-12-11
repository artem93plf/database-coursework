SELECT id, card_id, amount
FROM operations AS o
WHERE o.amount > (
    SELECT c.balance
    FROM cards AS c
    WHERE c.id = o.card_id
);