# Architecture

## Implemented state

The lab consists of a Premium Azure Databricks serverless workspace in Canada
Central, Unity Catalog governance, and ADLS Gen2-backed external storage. The
Unity Catalog metastore and catalog use the name `dbw_platform_lab`.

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

Azure Databricks Access Connector
└── dbw-platform-lab-access
    └── System-assigned managed identity
        └── Storage Blob Data Contributor (Azure RBAC)
            └── ADLS Gen2: dbwplatformlabadls01
                └── databricks/customers
                    └── Delta data for silver.customers_external

Unity Catalog storage integration
└── Storage credential: dbw_platform_lab_storage_cred
    └── External location: dbw_platform_lab_external
        └── silver.customers_external
```

The `bronze`, `silver`, and `gold` schemas illustrate a medallion organization.
`governance_lab` is a separate schema used for access-control testing. The
external table is stored at
`abfss://databricks@dbwplatformlabadls01.dfs.core.windows.net/customers` and
has five customer records.

## Integration flow

The Access Connector's system-assigned managed identity is authorized in Azure
through the **Storage Blob Data Contributor** role. Unity Catalog uses that
identity through `dbw_platform_lab_storage_cred`; the credential backs
`dbw_platform_lab_external`, which governs the ADLS path used by
`silver.customers_external`.

## Not yet implemented

- Terraform-managed infrastructure
- CI/CD workflows

No cloud identifiers, credentials, tokens, or secrets are recorded in this repository.
