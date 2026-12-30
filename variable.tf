variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
  default     = "BSES-Dev"
}
#===================================================================#
variable "network_security_group" {
    description = "Name of the Network Security Group"
  type = string
  default = "BSES_NSG"
}

#===================================================================#
variable "virtual_network" {
    description = "Name of the Virtual Network"
  type = string
  default = "BSES_VNet"

}
#===================================================================#
  variable "subnet" {
    description = "Name of the Subnet"
  type = string
  default = "BSES_Subnet"
  }
#===================================================================#
variable "network_interface" {
    description = "Name of the NIC"
  type = string
  default = "INDMAZ001_NIC01"
  }
#===================================================================#
  variable "virtual_machine" {
    description = "Name of the Virtual Machine"
  type = string
  default = "INDMAZ001"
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
    ManagedBy   = "Terraform"
    CreatedBy   = "Chandra"
  }
}
#===================================================================#