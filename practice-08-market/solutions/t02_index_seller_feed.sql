CREATE INDEX idx_products_seller_created
  ON products (seller_id, created_at)