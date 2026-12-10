UPDATE cards 
SET balance = balance - 1000, version = version + 1
WHERE (mask = '•• 9012' AND version = 3) OR (mask = '•• 5560' AND version = 4)