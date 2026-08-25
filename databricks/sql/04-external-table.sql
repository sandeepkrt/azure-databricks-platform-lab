-- Validation record for the completed Unity Catalog external Delta table.
-- The credential and external location were created through the Databricks UI.
-- No subscription IDs, tenant IDs, principal IDs, or credentials are recorded.

DESCRIBE EXTENDED dbw_platform_lab.silver.customers_external;

SELECT *
FROM dbw_platform_lab.silver.customers_external
ORDER BY customer_id;

SELECT COUNT(*) AS customer_count
FROM dbw_platform_lab.silver.customers_external;

-- Expected count: 5
-- Table type: EXTERNAL
-- Provider: Delta
-- Location:
-- abfss://databricks@dbwplatformlabadls01.dfs.core.windows.net/customers
-- Explicit schema used when recreating the table:
-- customer_id BIGINT, first_name STRING, last_name STRING, email STRING,
-- country STRING, signup_date DATE
