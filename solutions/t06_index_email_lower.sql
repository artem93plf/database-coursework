CREATE INDEX idx_customers_email_lower
  ON customers (lower(email))