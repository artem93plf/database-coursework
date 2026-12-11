SELECT
    card_id,
    id,
    created_at,
    ROW_NUMBER() OVER (
        PARTITION BY card_id
        ORDER BY created_at, id
    ) AS op_no,
    LAG(amount) OVER (
        PARTITION BY card_id
        ORDER BY created_at, id
    ) AS prev_amount
FROM operations;