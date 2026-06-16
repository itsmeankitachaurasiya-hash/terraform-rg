terraform {
  required_providers {
    azurerm={
        source = "hashicorp/azurerm"
        version="4.76.0"
    }
  }
}
provider "azurerm" {
  features {
    
  }
}
resource "azurerm_resource_group" "rg" {
  name = "rg1"
  location = "eastus"
}
resource "azurerm_virtual_network" "vnet" {
  name                = "vnet-dev"
  address_space       = ["10.0.0.0/16"]
  location            = "East US"
  resource_group_name = "rg1"
}