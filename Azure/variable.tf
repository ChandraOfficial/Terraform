variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
  default     = "Chandra-Dev"
}
#===================================================================#
variable "network_security_group" {
    description = "Name of the Network Security Group"
  type = string
  default = "Chandra_NSG"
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

variable "nat_pip_assoc" {
  description = "Name of the NAT Gateway Association"
  type        = string
}

variable "subnet_nat_gateway_assoc" {
  description = "Name of the Subnet NAT Gateway Association"
  type        = string
}

variable "nat_gateway_sku" {
  description = "SKU for NAT Gateway"
  type        = string
  default     = "Standard"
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
    CreatedBy   = "Chandra"
  }
}
#===================================================================#variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
  default     = "Chandra-Dev"
}
#===================================================================#
variable "network_security_group" {
    description = "Name of the Network Security Group"
  type = string
   default = "Chandra_NSG"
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
    description = "Name of the Public IP"
  type = string
  default = "INDMAZ001_PubIP"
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
    CreatedBy   = "Chandra"
  }
}
#===================================================================#variable "resource_group_name" {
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
