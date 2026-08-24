# Unity Catalog

Unity Catalog is enabled for this lab through metastore `dbw_platform_lab`. The catalog of the same name contains the following schemas:

| Schema | Purpose | Documented table |
| --- | --- | --- |
| `bronze` | Raw ingestion layer | `customers_raw` |
| `silver` | Refined customer layer | `customers` |
| `gold` | Aggregated business layer | `customer_summary_by_country` |
| `governance_lab` | Governance and access-control validation | `access_test` |

Use three-level names when querying objects, for example `dbw_platform_lab.silver.customers`.

The SQL scripts are a concise record of the catalog, medallion, and governance steps. They intentionally do not contain workspace URLs, user identities, role assignments, credentials, or cloud resource identifiers.
