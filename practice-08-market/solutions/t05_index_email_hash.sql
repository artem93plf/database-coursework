CREATE INDEX idx_customers_email_hash
  ON customers USING HASH (email)