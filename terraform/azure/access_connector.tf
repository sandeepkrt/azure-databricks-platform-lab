resource "azurerm_databricks_access_connector" "platform_lab" {
  name                = "dbw-platform-lab-access"
  resource_group_name = azurerm_resource_group.platform_lab.name
  location            = "Canada Central"

  identity {
    type = "SystemAssigned"
  }
}
