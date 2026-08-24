# Azure Databricks Platform Engineering Lab

A public, hands-on lab documenting the incremental build of an Azure Databricks platform with Unity Catalog governance.

## Current scope

This first milestone captures only the work completed so far:

- An Azure Databricks **Premium** workspace with serverless compute available.
- Unity Catalog enabled through metastore `dbw_platform_lab`.
- Catalog `dbw_platform_lab`.
- Medallion schemas: `bronze`, `silver`, and `gold`.
- Governance schema: `governance_lab`.
- Tables created during the lab:
  - `bronze.customers_raw`
  - `silver.customers`
  - `gold.customer_summary_by_country`
  - `governance_lab.access_test`

No Azure Storage, Access Connector, storage credential, external location, external table, Terraform deployment, or CI/CD resource has been created for this repository yet.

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

## Next milestone

Provision and document ADLS Gen2, an Access Connector, a Unity Catalog storage credential, an external location, and an external table. Those Azure resources are deliberately out of scope for this initial commit.
