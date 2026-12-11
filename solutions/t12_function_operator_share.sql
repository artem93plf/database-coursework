CREATE OR REPLACE FUNCTION operator_ticket_percent(p_operator_id integer)
RETURNS numeric AS $$
DECLARE
    operator_count integer;
    total_count integer;
BEGIN
    SELECT COUNT(*) INTO operator_count
    FROM tickets
    WHERE operator_id = p_operator_id;

    SELECT COUNT(*) INTO total_count
    FROM tickets;

    RETURN COALESCE(
        ROUND(100.0 * operator_count / NULLIF(total_count, 0), 2),
        0.00
    );
END;
$$ LANGUAGE plpgsql;

SELECT
    full_name AS operator_name,
    operator_ticket_percent(id) AS ticket_percent
FROM operators
WHERE is_active = TRUE
ORDER BY operator_name;