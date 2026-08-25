data "azurerm_client_config" "current" {}

resource "azurerm_role_assignment" "storage_blob_data_contributor" {
  scope = "/subscriptions/${data.azurerm_client_config.current.subscription_id}/resourcegroups/rg-databricks-platform-lab/providers/Microsoft.Storage/storageAccounts/dbwplatformlabadls01"

  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_databricks_access_connector.platform_lab.identity[0].principal_id
}
