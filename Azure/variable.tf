#===================================================================#
variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
  default     = "Chandra-Dev"
}

#===================================================================#
variable "virtual_network" {
    description = "Name of the Virtual Network"
  type = string
  default = "Chandra_VNet"

}
#===================================================================#
  variable "subnet" {
    description = "Name of the Subnet"
  type = string
  default = "Chandra_Subnet"
  }
#===================================================================#
variable "network_interface" {
    description = "Name of the NIC"
  type = string
  default = "INDMAZ001_NIC01"
  }

  #===================================================================#
variable "public_ip" {
  description = "Name of the Azure Public IP"
  type        = string
  default     = "INDMAZ001_PubIP"
}
  #===================================================================#
variable "nat_gateway" {
  description = "Name of the NAT Gateway"
  type        = string
  default     = "INDMAZ001_NATGateway"
}

#===================================================================#
  variable "virtual_machine" {
    description = "Name of the Virtual Machine"
  type = string
  default = "INDMAZ001"
  }

 #===================================================================#
  variable "os_disk" {
    description = "Name of the OS Disk"
  type = string
  default = "INDMAZ001_OSDisk1"
  } 
   #===================================================================#
  variable "data_disk" {
    description = "Name of the Data Disk"
  type = string
  default = "INDMAZ001_DataDisk1"
  } 
#===================================================================#
variable "location" {
  description = "Azure region"
  type        = string
  default     = "Central India"
}
#===================================================================#
variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "Dev"
}
#===================================================================#
variable "tags" {
  description = "Azure resource tags"
  type        = map(string)

  default = {
    Environment = "Dev"
    CreatedBy   = "Chandra"
  }
}
#===================================================================#
