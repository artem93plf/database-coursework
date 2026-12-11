UPDATE cards 
SET balance = balance - 2000
WHERE mask = '•• 9012' AND balance >= 2000;

UPDATE jars
SET balance = balance + 2000
WHERE title = 'Отпуск в Сочи'