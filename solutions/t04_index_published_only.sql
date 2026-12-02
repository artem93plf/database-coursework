CREATE INDEX idx_products_published_created
  ON products (created_at)
WHERE status = 'published'