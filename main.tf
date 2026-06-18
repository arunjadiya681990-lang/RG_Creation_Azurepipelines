resource "azurerm_resource_group" "myrg" {
    name = "arun_ghar"
    location = "westus"
}

resource "azurerm_storage_account" "myst" {
  name = "mystrq"
  resource_group_name = azurerm_resource_group.myrg.name
  location = azurerm_resource_group.myrg.location
  account_tier = "Standard"
  account_replication_type = "LRS"
  
}

resource "azurerm_storage_container" "mycont" {
  name = "ghiscon"
  storage_account_name = azurerm_storage_account.myst.name
  container_access_type = "private"
}