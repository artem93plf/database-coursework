CREATE UNIQUE INDEX idx_products_seller_title_uniq
  ON products (seller_id, title)