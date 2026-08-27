terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }

  # We will store state locally for this zero-dollar sandbox, 
  # but in enterprise environments, this points to remote secure storage (e.g., Azure Blob).
}

provider "azurerm" {
  features {}
}