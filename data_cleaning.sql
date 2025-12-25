sql/
data_cleaning.sql
-- =====================================================
-- FILE        : data_cleaning.sql
-- PROJECT     : Sales Data Analysis
-- AUTHOR      : Salvatore Ganang Bayu Kurniadi
-- DESCRIPTION : Data cleaning and preprocessing steps
-- TOOL        : MySQL
-- =====================================================


-- -----------------------------------------------------
-- CONTEXT
-- Raw sales data imported from CSV into table: updated_sales
-- Initial issues identified:
-- - Numeric fields stored as TEXT
-- - Date stored as TEXT
-- - No primary key
-- -----------------------------------------------------


-- =====================================================
-- STEP 1: ADD SURROGATE PRIMARY KEY
-- Purpose: Enable safe updates and row-level tracking
-- =====================================================
ALTER TABLE updated_sales
ADD COLUMN row_id INT AUTO_INCREMENT PRIMARY KEY;


-- =====================================================
-- STEP 2: CLEAN & CONVERT quantity_ordered (TEXT → INT)
-- =====================================================
ALTER TABLE updated_sales
ADD COLUMN quantity_ordered_int INT;

UPDATE updated_sales
SET quantity_ordered_int = CAST(quantity_ordered AS UNSIGNED)
WHERE quantity_ordered REGEXP '^[0-9]+$'
  AND row_id > 0;


-- =====================================================
-- STEP 3: CLEAN & CONVERT price_each (TEXT → DECIMAL)
-- =====================================================
ALTER TABLE updated_sales
ADD COLUMN price_each_dec DECIMAL(10,2);

UPDATE updated_sales
SET price_each_dec = CAST(price_each AS DECIMAL(10,2))
WHERE price_each REGEXP '^[0-9]+(\\.[0-9]+)?$'
  AND row_id > 0;


-- =====================================================
-- STEP 4: CLEAN & CONVERT order_date (TEXT → DATETIME)
-- Format detected: MM/DD/YY HH:MM
-- =====================================================
ALTER TABLE updated_sales
ADD COLUMN order_date_dt DATETIME;

UPDATE updated_sales
SET order_date_dt = STR_TO_DATE(order_date, '%m/%d/%y %H:%i')
WHERE order_date IS NOT NULL
  AND row_id > 0;


-- =====================================================
-- STEP 5: CLEAN & CONVERT order_id (TEXT → INT)
-- =====================================================
ALTER TABLE updated_sales
ADD COLUMN order_id_int INT;

UPDATE updated_sales
SET order_id_int = CAST(order_id AS UNSIGNED)
WHERE order_id REGEXP '^[0-9]+$'
  AND row_id > 0;


-- =====================================================
-- STEP 6: FINALIZE CLEAN DATA STRUCTURE
-- Drop old TEXT columns and rename cleaned columns
-- =====================================================
ALTER TABLE updated_sales
DROP COLUMN quantity_ordered,
DROP COLUMN price_each,
DROP COLUMN order_date,
DROP COLUMN order_id;

ALTER TABLE updated_sales
RENAME COLUMN quantity_ordered_int TO quantity_ordered,
RENAME COLUMN price_each_dec TO price_each,
RENAME COLUMN order_date_dt TO order_date,
RENAME COLUMN order_id_int TO order_id;


-- =====================================================
-- END OF DATA CLEANING
-- Dataset is ready for final validation and analysis
-- =====================================================