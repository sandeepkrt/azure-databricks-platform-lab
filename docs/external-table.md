# External Delta Table

## Completed integration

The completed external-storage path is:

```text
Azure Databricks Access Connector: dbw-platform-lab-access
  └── system-assigned managed identity
      └── Azure RBAC: Storage Blob Data Contributor
          └── ADLS Gen2 account: dbwplatformlabadls01
              └── container: databricks
                  └── customers path
                      └── Unity Catalog external table:
                          dbw_platform_lab.silver.customers_external
```

Unity Catalog uses storage credential `dbw_platform_lab_storage_cred` and
external location `dbw_platform_lab_external` to authorize this integration.
The Delta table is located at
`abfss://databricks@dbwplatformlabadls01.dfs.core.windows.net/customers`.

## Table state

`dbw_platform_lab.silver.customers_external` is an external Delta table with
five customer records and the following explicitly defined schema:

| Column | Type |
| --- | --- |
| `customer_id` | `BIGINT` |
| `first_name` | `STRING` |
| `last_name` | `STRING` |
| `email` | `STRING` |
| `country` | `STRING` |
| `signup_date` | `DATE` |

## Delta metadata/schema mismatch

The first external-table creation attempt found an existing Delta transaction
log at the target path, producing a metadata/schema mismatch. The table
definition alone was not sufficient because the existing Delta metadata also
described the path.

Resolution:

1. Drop the external-table metadata.
2. Delete the empty external `customers` path, including its stale Delta
   metadata.
3. Recreate the external table at the path with the explicit schema.
4. Load the five records and validate the table with a query and row count.

This procedure applies only to an intentionally empty path. Do not delete a
path that contains data that must be retained.
