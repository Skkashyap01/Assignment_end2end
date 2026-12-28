terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  subscription_id = "5783612e-e699-4604-add2-de912b34b260"
  features {}
}