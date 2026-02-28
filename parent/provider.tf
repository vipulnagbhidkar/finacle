terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.60.0"
    }
  }
}
provider "azurerm" {
  features {}
  subscription_id = "3bbeaf61-7d65-4a9d-be09-d168ee4b1fda"
}