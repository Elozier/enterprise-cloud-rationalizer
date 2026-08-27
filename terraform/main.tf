# Random string for unique naming suffixes in our sandbox
resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# Core Enterprise Management Group Root Hierarchy
resource "azurerm_management_group" "root" {
  display_name = "Enterprise Root"
}

resource "azurerm_management_group" "landing_zones" {
              display_name               = "Landing Zones"
  parent_management_group_id = azurerm_management_group.root.id
}

resource "azurerm_management_group" "connectivity" {
              display_name               = "Connectivity & Security"
  parent_management_group_id = azurerm_management_group.root.id
}

# Primary Resource Group for our Migrated Workloads Sandbox
resource "azurerm_resource_group" "rg_landing_zone" {
  name     = "rg-enterprise-lz-${random_string.suffix.result}"
  location = "eastus"

  tags = {
    Environment = "Enterprise-Migration"
    ManagedBy   = "Terraform"
    Project     = "Cloud-Rationalizer"
  }
}

output "resource_group_name" {
  value       = azurerm_resource_group.rg_landing_zone.name
  description = "The name of the core landing zone resource group."
}