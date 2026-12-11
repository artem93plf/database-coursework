INSERT INTO operations (card_id, jar_id, kind, amount, status, attempts, created_at)
VALUES (
  (SELECT id 
  FROM cards 
  WHERE mask = '•• 9012'),
  (SELECT id
  FROM jars
  WHERE title = 'Отпуск в Сочи'),
  'deposit',
  (SELECT (target_amount - balance)
  FROM jars
  WHERE title = 'Отпуск в Сочи'),
  'ok', 
  1,
  '2026-03-01 10:00:00'
)