#=========================================================#

resource "azurerm_resource_group" "resource_group" {
  name = "Terraform_RG"
  location = "centralindia"
}
#=========================================================#
resource "azurerm_storage_account" "storage_account" {
  name                     = "storage767865757642757"
  resource_group_name      = azurerm_resource_group.resource_group.name
  location                 = azurerm_resource_group.resource_group.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
 allow_nested_items_to_be_public = "true"
}

#=========================================================#

resource "azurerm_storage_container" "storage_container" {
  name = "terraform"
  storage_account_id = azurerm_storage_account.storage_account.id
  container_access_type = "private"
}

#=========================================================#
resource "azurerm_storage_blob" "storage_blob" {
  name = "sample.txt"
  storage_container_id = azurerm_storage_container.storage_container.id
  type = "Block"
  source = "sample.txt"
}
