resource "azurerm_resource_group" "rg" {
  name = var.resource_group_name
  location = var.location
  tags = var.tags
}

#===================================================================#
resource "azurerm_virtual_network" "vnet" {
  name = var.virtual_network
  resource_group_name = var.resource_group_name
  location = var.location
  address_space = ["10.201.1.0/24"]
  dns_servers         = ["10.201.1.2", "10.201.1.3"]
  tags = var.tags
  depends_on = [ azurerm_resource_group.rg ]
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
    primary                       = true
    public_ip_address_id = azurerm_public_ip.pip.id
  

  }
depends_on = [ 
              azurerm_virtual_network.vnet,
              azurerm_public_ip.pip
 ]
}

#===================================================================#
resource "azurerm_windows_virtual_machine" "vm" {
  name                = var.virtual_machine
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = "Standard_B2as_v2"
  admin_username      = "demouser"
  admin_password      = "Password123!@#"
  tags = var.tags
   network_interface_ids = [azurerm_network_interface.nic.id
  ] 

  os_disk {
    name                 = var.os_disk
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
resource "azurerm_public_ip" "pip" {
  name                = var.public_ip
  resource_group_name = var.resource_group_name
  location            = var.location
  allocation_method   = "Static"
  sku               = "Standard"
}
#===================================================================#
resource "azurerm_network_security_group" "nsg" {
  name                = "INDMAZ001_NSG"
  location            = var.location
  resource_group_name = var.resource_group_name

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
depends_on = [ azurerm_network_interface.nic ]
}
#===================================================================#
resource "azurerm_network_interface_security_group_association" "nic-nsg" {
  network_interface_id      = azurerm_network_interface.nic.id
  network_security_group_id = azurerm_network_security_group.nsg.id
}
#===================================================================#
resource "azurerm_managed_disk" "data_disk" {
  name                 = var.data_disk
  location             = var.location
  resource_group_name  = var.resource_group_name
  storage_account_type = "Standard_LRS"
  create_option        = "Empty"
  disk_size_gb         = 16
}

#===================================================================#
resource "azurerm_virtual_machine_data_disk_attachment" "attach_disk" {
  managed_disk_id    = azurerm_managed_disk.data_disk.id
  virtual_machine_id = azurerm_windows_virtual_machine.vm.id
  lun     = 0
  caching = "ReadWrite"
}
#===================================================================#
