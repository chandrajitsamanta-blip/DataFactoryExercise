--USE retail_oltp;


CREATE DATABASE IF NOT EXISTS retail_oltp;
USE retail_oltp;

CREATE TABLE orders_header (
    order_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    order_ts DATETIME,
    status VARCHAR(20),
    payload_json JSON,
    updated_at DATETIME
);

INSERT INTO orders_header VALUES
('ORD-9001', 'CUST-101', '2026-12-22 11:00:00', 'DELIVERED',
 '{"items": [
     {"sku": "LAP-01", "qty": 1, "price": 75000},
     {"sku": "MOU-02", "qty": 2, "price": 1500}
   ], "discount_pct": 10}',
 '2026-12-23 16:00:00'),
('ORD-9002', 'CUST-102', '2026-12-24 15:20:00', 'SHIPPED',
 '{"items": [
     {"sku": "MON-05", "qty": 1, "price": 22000}
   ], "discount_pct": 0}',
 '2026-12-24 18:10:00'),
('ORD-9003', 'CUST-101', '2026-12-25 10:05:00', 'PENDING',
 '{"items": [
     {"sku": "KEY-09", "qty": 1, "price": 4500},
     {"sku": "USB-03", "qty": 3, "price": 800}
   ], "discount_pct": 5}',
 '2026-12-25 10:05:00');
