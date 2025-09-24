/* 1️⃣  INSERT sample customers  */
INSERT INTO customers (name, email, phone, address)
VALUES
  ('Amit Sharma', 'amit@example.com', '9876543210', 'Delhi'),
  ('Priya Rao',   'priya@example.com', NULL,        'Hyderabad'), -- phone unknown → NULL
  ('John Paul',   NULL,               '9123456780', 'Mumbai');    -- email missing → NULL

/* 2️⃣  INSERT sample products  */
INSERT INTO products (product_name, price, stock_qty)
VALUES
  ('Wireless Mouse', 799.00, 150),
  ('Laptop Sleeve',  1200.00,  80),
  ('USB-C Cable',     299.00, NULL); -- stock not yet counted → NULL

/* 3️⃣  INSERT orders (using DEFAULT for order_date) */
INSERT INTO orders (customer_id, total_amount)
VALUES
  (1, 1999.00),
  (2,  799.00);

/* 4️⃣  INSERT order items  */
INSERT INTO order_items (order_id, product_id, quantity, item_price)
VALUES
  (1, 1, 1, 799.00),    -- Wireless Mouse
  (1, 2, 1, 1200.00),   -- Laptop Sleeve
  (2, 1, 1, 799.00);    -- Priya bought Mouse only

/* Update a missing email once customer shares it */
UPDATE customers
SET email = 'johnpaul@example.com'
WHERE name = 'John Paul';

/* Correct product stock after counting */
UPDATE products
SET stock_qty = 200
WHERE product_name = 'USB-C Cable';

/* Give a discount on Laptop Sleeve */
UPDATE products
SET price = price - 100
WHERE product_name = 'Laptop Sleeve';

/* Delete a test customer (example cleanup) */
DELETE FROM customers
WHERE name = 'Test User';

/* Delete any orders with no items (data hygiene) */
DELETE FROM orders
WHERE order_id NOT IN (SELECT DISTINCT order_id FROM order_items);
