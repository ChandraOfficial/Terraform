resource "azurerm_resource_group" "rg" {
  name = var.resource_group_name
  location = var.location
  tags = var.tags
}

#===================================================================#
resource "azurerm_network_security_group" "nsg" {
  name                = var.network_security_group
  location            = var.location
  resource_group_name = var.resource_group_name
  tags = var.tags

  security_rule {
    name                       = "Allow-RDP"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}
#===================================================================#
resource "azurerm_virtual_network" "vnet" {
  name = var.virtual_network
  resource_group_name = var.resource_group_name
  location = var.location
  address_space = ["10.201.1.0/24"]
  dns_servers         = ["10.201.1.2", "10.201.1.3"]
  tags = var.tags
 depends_on = [ azurerm_network_security_group.nsg ]
  }

#===================================================================#
resource "azurerm_subnet" "subnet" {
name = var.subnet
resource_group_name = var.resource_group_name
virtual_network_name = var.virtual_network
address_prefixes = ["10.201.1.0/28"]
depends_on = [ azurerm_virtual_network.vnet ]
  
}

#===================================================================#
resource "azurerm_network_interface" "nic" {
  name                = var.network_interface
  location            = var.location
  resource_group_name = var.resource_group_name
  tags = var.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet.id
    private_ip_address_allocation = "Dynamic"

  }
 depends_on = [ azurerm_network_security_group.nsg ]
}

#===================================================================#
resource "azurerm_public_ip" "pip" {
  name                = var.public_ip
  location            = var.location
  resource_group_name = var.resource_group_name

  allocation_method = "Static"
  sku               = "Standard"
}

#===================================================================#
resource "azurerm_nat_gateway" "nat" {
  name                    = var.nat_gateway
  location                = var.location
  resource_group_name     = var.resource_group_name
  sku_name                = var.nat_gateway_sku
}
#===================================================================#
resource "azurerm_nat_gateway_public_ip_association" "natpipassoc" {
  nat_gateway_id       = azurerm_nat_gateway.nat.id
  public_ip_address_id = azurerm_public_ip.pip.id
}
#===================================================================#
resource "azurerm_subnet_nat_gateway_association" "natsubnetassoc" {
  subnet_id      = azurerm_subnet.subnet.id
  nat_gateway_id = azurerm_nat_gateway.nat.id
}
#===================================================================#
resource "azurerm_windows_virtual_machine" "vm" {
  name                = var.virtual_machine
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = "Standard_B2ats_v2"
  admin_username      = "demouser"
  admin_password      = "Password123!@#"
  tags = var.tags
   network_interface_ids = [azurerm_network_interface.nic.id
  ] 

  os_disk {
    name                 = "INDMAZ001_OSDisk1"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2025-Datacenter"
    version   = "latest"
  }
  depends_on = [ azurerm_network_interface.nic ]
}
#===================================================================#
