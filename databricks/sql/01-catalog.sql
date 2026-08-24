-- Unity Catalog foundation for the completed lab milestone.
-- Run in a Unity Catalog-enabled Databricks SQL warehouse or notebook.

CREATE CATALOG IF NOT EXISTS dbw_platform_lab;

CREATE SCHEMA IF NOT EXISTS dbw_platform_lab.bronze;
CREATE SCHEMA IF NOT EXISTS dbw_platform_lab.silver;
CREATE SCHEMA IF NOT EXISTS dbw_platform_lab.gold;
CREATE SCHEMA IF NOT EXISTS dbw_platform_lab.governance_lab;

SHOW SCHEMAS IN dbw_platform_lab;
