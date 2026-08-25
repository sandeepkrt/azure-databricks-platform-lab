resource "azurerm_storage_account" "platform_lab" {
  name                = "dbwplatformlabadls01"
  resource_group_name = azurerm_resource_group.platform_lab.name
  location            = "Canada Central"

  account_tier             = "Standard"
  account_replication_type = "LRS"

  is_hns_enabled                  = true
  allow_nested_items_to_be_public = false

}
