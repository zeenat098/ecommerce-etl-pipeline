-- =============================================
-- E-commerce ETL Pipeline — Schema
-- =============================================

CREATE TABLE IF NOT EXISTS products (
    product_id   INTEGER PRIMARY KEY,
    title        TEXT NOT NULL,
    price        NUMERIC(10,2),
    category     TEXT,
    description  TEXT
);

CREATE TABLE IF NOT EXISTS users (
    user_id  INTEGER PRIMARY KEY,
    name     TEXT NOT NULL,
    email    TEXT,
    city     TEXT
);

CREATE TABLE IF NOT EXISTS orders (
    order_id    INTEGER,
    user_id     INTEGER REFERENCES users(user_id),
    order_date  DATE,
    product_id  INTEGER REFERENCES products(product_id),
    quantity    INTEGER,
    PRIMARY KEY (order_id, product_id)
);

-- Derived view: order lines with full detail
CREATE OR REPLACE VIEW order_summary AS
SELECT
    o.order_id,
    o.order_date,
    u.user_id,
    u.name        AS customer_name,
    u.city,
    p.product_id,
    p.title       AS product_title,
    p.category,
    p.price,
    o.quantity,
    ROUND((p.price * o.quantity)::numeric, 2) AS line_total
FROM orders o
JOIN users    u ON o.user_id    = u.user_id
JOIN products p ON o.product_id = p.product_id;