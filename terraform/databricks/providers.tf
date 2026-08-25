terraform {
  required_version = ">= 1.15.0"

  required_providers {
    databricks = {
      source  = "databricks/databricks"
      version = "~> 1.0"
    }
  }
}

provider "databricks" {
  host                        = var.databricks_host
  azure_workspace_resource_id = var.azure_workspace_resource_id
}
