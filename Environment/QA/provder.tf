terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "infra_app"
    storage_account_name = "backendstg002"
    container_name       = "tfstate"
    key                  = "qa.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}
