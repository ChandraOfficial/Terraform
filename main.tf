resource "azurerm_resource_group" "resource_group" {
  name = var.resource_group_name
  location = var.location
  tags = var.tags
}
#===================================================================#
resource "azurerm_network_security_group" "network_security_group" {
  name = var.network_security_group
  location = var.location
  resource_group_name = var.resource_group_name
  tags = var.tags
depends_on = [ azurerm_resource_group.resource_group ]
}

#===================================================================#
resource "azurerm_virtual_network" "virtual_network" {
  name = var.virtual_network
  resource_group_name = var.resource_group_name
  location = var.location
  address_space = ["10.200.0.0/24"]
  dns_servers         = ["10.200.0.4", "10.200.0.5"]
  tags = var.tags
  depends_on = [ azurerm_network_security_group.network_security_group ]
  }

#===================================================================#
resource "azurerm_subnet" "subnet" {
name = var.subnet
resource_group_name = var.resource_group_name
virtual_network_name = var.virtual_network
address_prefixes = ["10.200.0.0/28"]
depends_on = [ azurerm_virtual_network.virtual_network ]
  
}

#===================================================================#
resource "azurerm_network_interface" "network_interface" {
  name                = var.network_interface
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet.id
    private_ip_address_allocation = "Dynamic"
  }
}

#===================================================================#