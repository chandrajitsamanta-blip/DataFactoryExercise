-- use database enterprise_dw

CREATE SCHEMA IF NOT EXISTS meta;
CREATE SCHEMA IF NOT EXISTS crm_src;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;

-- 1. Metadata Control Table
CREATE TABLE meta.pipeline_control (
    source_id SERIAL PRIMARY KEY,
    source_system VARCHAR(50),
    source_object VARCHAR(100),
    load_type VARCHAR(20),
    watermark_col VARCHAR(50),
    last_watermark TIMESTAMP,
    target_bronze_folder VARCHAR(200),
    is_active BOOLEAN DEFAULT TRUE
);

INSERT INTO meta.pipeline_control (
    source_system, source_object, load_type,
    watermark_col, last_watermark, target_bronze_folder
) VALUES
('MYSQL', 'orders_header', 'INCREMENTAL',
 'updated_at', '2026-12-01 00:00:00', 'bronze/mysql/orders'),
('POSTGRES', 'crm_src.customers', 'INCREMENTAL',
 'modified_ts', '2026-12-01 00:00:00', 'bronze/pg/customers'),
('FILE_CSV', 'csv/inventory_snapshot.csv', 'FULL',
 NULL, NULL, 'bronze/files/inventory'),
('FILE_EXCEL', 'excel/regional_targets.xlsx', 'FULL',
 NULL, NULL, 'bronze/files/targets'),
('REST_API', 'exchange_rates', 'FULL',
 NULL, NULL, 'bronze/api/fx_rates');

-- 2. Audit & Error Log Table
CREATE TABLE meta.etl_audit_log (
    log_id SERIAL PRIMARY KEY,
    pipeline_name VARCHAR(100),
    run_id VARCHAR(100),
    source_object VARCHAR(100),
    status VARCHAR(20),
    rows_copied INT,
    error_message TEXT,
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Complex Source Table (JSONB + Text Array)
CREATE TABLE crm_src.customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(100),
    tier_code VARCHAR(10),
    preferences JSONB,
    tags TEXT[],
    modified_ts TIMESTAMP
);

INSERT INTO crm_src.customers VALUES
('CUST-101', 'Aarav Sharma', 'PLATINUM',
 '{"channel": "mobile", "opt_in": true,
   "limits": {"daily": 50000, "currency": "INR"}}',
 ARRAY['VIP', 'EARLY_ADOPTER'], '2026-12-20 10:15:00'),
('CUST-102', 'Meera Nair', 'GOLD',
 '{"channel": "web", "opt_in": false,
   "limits": {"daily": 20000, "currency": "INR"}}',
 ARRAY['RETAIL'], '2026-12-24 14:30:00'),
('CUST-103', 'Rohan Verma', 'SILVER',
 '{"channel": "store", "opt_in": true, "limits": null}',
 ARRAY['NEW'], '2026-12-25 09:00:00');
