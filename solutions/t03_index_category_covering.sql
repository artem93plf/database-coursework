CREATE INDEX idx_products_category_cover 
  ON products (category) INCLUDE (title, price)