terraform {

  backend "azurerm" {
    resource_group_name  = "terraform-state-rg"
    storage_account_name = "ioditntfst01"
    container_name       = "terraform-state"
    key                  = "io-infra.platform.app-routing.dev.tfstate"
    use_azuread_auth     = true
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "< 5.0.0"
    }
  }
}

locals {
  dev_io_subscription_id = "a4e96bcd-59dc-4d66-b2f7-5547ad157c12"
}

provider "azurerm" {
  subscription_id = local.dev_io_subscription_id

  features {
  }
}
