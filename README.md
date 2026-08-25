# Azure Databricks Platform Engineering Lab

A public, hands-on lab documenting the incremental build of an Azure Databricks platform with Unity Catalog governance.

## Current scope

This first milestone captures only the work completed so far:

- An Azure Databricks **Premium** serverless workspace in **Canada Central**.
- Unity Catalog enabled through metastore `dbw_platform_lab`.
- Catalog `dbw_platform_lab`.
- Medallion schemas: `bronze`, `silver`, and `gold`.
- Governance schema: `governance_lab`.
- Tables created during the lab:
  - `bronze.customers_raw`
  - `silver.customers`
  - `gold.customer_summary_by_country`
  - `governance_lab.access_test`
- Azure Data Lake Storage Gen2 account `dbwplatformlabadls01`, with the
  `databricks` container and `customers` path.
- Azure Databricks Access Connector `dbw-platform-lab-access`, using a
  system-assigned managed identity.
- Azure RBAC role **Storage Blob Data Contributor** assigned to that Access
  Connector identity for the storage account.
- Unity Catalog storage credential `dbw_platform_lab_storage_cred` and
  external location `dbw_platform_lab_external`.
- External Delta table `silver.customers_external`, backed by
  `abfss://databricks@dbwplatformlabadls01.dfs.core.windows.net/customers` and
  containing five customer records.

Terraform deployment and CI/CD resources are intentionally not part of this
milestone.

## Architecture so far

```text
Azure Subscription
└── Azure Databricks Workspace (Premium)
    ├── Serverless compute
    └── Unity Catalog metastore: dbw_platform_lab
        └── Catalog: dbw_platform_lab
            ├── bronze
            │   └── customers_raw
            ├── silver
            │   └── customers
            ├── gold
            │   └── customer_summary_by_country
            └── governance_lab
                └── access_test

Azure Data Lake Storage Gen2
└── dbwplatformlabadls01
    └── databricks/customers
        └── Delta data for silver.customers_external

Azure Databricks Access Connector
└── dbw-platform-lab-access (system-assigned managed identity)
    └── Storage Blob Data Contributor on dbwplatformlabadls01
        └── Unity Catalog storage credential: dbw_platform_lab_storage_cred
            └── External location: dbw_platform_lab_external
```

See [architecture.md](docs/architecture.md) and [unity-catalog.md](docs/unity-catalog.md) for the documented state and [databricks/sql](databricks/sql) for the associated SQL record.

## Repository layout

```text
docs/                 Architecture and governance notes
databricks/sql/       SQL used to establish and validate the lab
terraform/azure/      Reserved for future Azure infrastructure code
terraform/databricks/ Reserved for future Databricks infrastructure code
```

## Security

This is a public repository. Never commit subscription IDs, tenant IDs, client IDs, client secrets, Databricks personal access tokens, passwords, connection strings, storage account keys, or `.tfvars` files containing values.

## Troubleshooting captured in this milestone

Creating the external table initially encountered a Delta metadata/schema
mismatch because the target path already contained an existing Delta
transaction log. The resolution was to remove the empty external path, then
recreate the external Delta table using an explicit schema before loading the
five records. See [external-table.md](docs/external-table.md) and
[04-external-table.sql](databricks/sql/04-external-table.sql).

## Next milestone

Add Terraform-managed infrastructure and CI/CD without committing cloud IDs,
credentials, tokens, or secrets.
