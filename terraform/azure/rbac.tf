resource "azurerm_role_assignment" "storage_blob_data_contributor" {
  scope                = "/subscriptions/d6bf8292-ea11-4e64-b482-3e8a34507405/resourcegroups/rg-databricks-platform-lab/providers/Microsoft.Storage/storageAccounts/dbwplatformlabadls01"
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_databricks_access_connector.platform_lab.identity[0].principal_id
}
