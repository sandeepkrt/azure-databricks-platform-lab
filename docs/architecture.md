# Architecture

## Implemented state

The lab currently consists of a Premium Azure Databricks workspace, serverless compute, and Unity Catalog governance. The Unity Catalog metastore and catalog use the name `dbw_platform_lab`.

```text
Azure Databricks Workspace
├── Premium tier
├── Serverless compute
└── Unity Catalog
    └── dbw_platform_lab
        ├── bronze.customers_raw
        ├── silver.customers
        ├── gold.customer_summary_by_country
        └── governance_lab.access_test
```

The `bronze`, `silver`, and `gold` schemas illustrate a medallion organization. `governance_lab` is a separate schema used for access-control testing.

## Explicitly not yet implemented

- Azure Data Lake Storage Gen2
- Azure Databricks Access Connector
- Unity Catalog storage credential
- Unity Catalog external location
- External tables
- Terraform-managed infrastructure
- CI/CD workflows

No cloud identifiers, credentials, tokens, or secrets are recorded in this repository.
