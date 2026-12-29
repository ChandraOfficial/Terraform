terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0"
    }
  }
}

provider "azurerm" {
subscription_id   = "b9d93073-4010-47a2-bd4e-a095cb1150e2"
client_id         = "fb31d4fa-4f7a-4c9e-a431-32303155ca4d"
client_secret     = "rm78Q~RnKipWIPmlGKWoqdyPpVCvp5l4S_B3ecCc"
tenant_id         = "95b68a88-cf7d-46fa-a1bc-25fc12759bf0"
  features {}
}
