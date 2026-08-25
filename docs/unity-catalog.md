# Unity Catalog

Unity Catalog is enabled for this lab through metastore `dbw_platform_lab`. The catalog of the same name contains the following schemas:

| Schema | Purpose | Documented table |
| --- | --- | --- |
| `bronze` | Raw ingestion layer | `customers_raw` |
| `silver` | Refined customer layer | `customers`, `customers_external` |
| `gold` | Aggregated business layer | `customer_summary_by_country` |
| `governance_lab` | Governance and access-control validation | `access_test` |

Use three-level names when querying objects, for example `dbw_platform_lab.silver.customers`.

## External storage integration

Unity Catalog storage credential `dbw_platform_lab_storage_cred` uses the
system-assigned managed identity of Azure Databricks Access Connector
`dbw-platform-lab-access`. That identity has the Azure RBAC **Storage Blob Data
Contributor** role on ADLS Gen2 account `dbwplatformlabadls01`.

External location `dbw_platform_lab_external` governs the `databricks`
container. External Delta table `dbw_platform_lab.silver.customers_external`
uses the `customers` path and contains five records with this schema:

| Column | Type |
| --- | --- |
| `customer_id` | `BIGINT` |
| `first_name` | `STRING` |
| `last_name` | `STRING` |
| `email` | `STRING` |
| `country` | `STRING` |
| `signup_date` | `DATE` |

The SQL scripts are a concise record of the catalog, medallion, governance,
and external-table validation steps. They intentionally do not contain
workspace URLs, user identities, subscription or tenant IDs, credentials, or
secrets.
