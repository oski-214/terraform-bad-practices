# BAD TERRAFORM CODE - Does NOT follow best practices
# This code intentionally violates AVM guidelines and security best practices

terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      # BAD: No version constraint pinned
    }
  }
  # BAD: No backend configuration
}

provider "azurerm" {
  features {}
  # BAD: No subscription_id specified
}

# BAD: Hardcoded resource group name instead of using variables
resource "azurerm_resource_group" "rg" {
  name     = "rg-bad-example"
  location = "eastus"
  # BAD: No tags applied
}

# CONTAINER REGISTRY WITH MULTIPLE ISSUES
resource "azurerm_container_registry" "acr" {
  name                = "acrBadExample123"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  sku                 = "Basic"  # BAD: Using Basic SKU instead of Premium for production

  # BAD: Admin user enabled - security vulnerability
  admin_enabled = true

  # BAD: Public network access enabled without restrictions
  public_network_access_enabled = true

  # BAD: No network rules defined
  # BAD: No private endpoint configuration
  # BAD: No georeplications for HA
  # BAD: No retention policy
  # BAD: No encryption configuration
  # BAD: No tags

  # BAD: Anonymous pull disabled but should be explicit
  anonymous_pull_enabled = false

  # BAD: No zone redundancy
  zone_redundancy_enabled = false

  # BAD: Export policy enabled - data exfiltration risk
  export_policy_enabled = true
}

# BAD: Another container registry with duplicate code (no modules)
resource "azurerm_container_registry" "acr2" {
  name                = "acrBadExampleTwo456"
  resource_group_name = azurerm_resource_group.rg.name
  location            = "westus"  # BAD: Hardcoded location different from RG
  sku                 = "Standard"

  admin_enabled                 = true  # BAD: Admin still enabled
  public_network_access_enabled = true
  
  # BAD: No lifecycle management
  # BAD: No monitoring/diagnostics
}

# BAD: Hardcoded secrets in code
locals {
  # SECURITY ISSUE: Never store secrets in code
  admin_password = "SuperSecretPassword123!"
  connection_string = "Server=myserver;Database=mydb;User=admin;Password=badpassword"
}

# BAD: Resource without proper naming convention
resource "azurerm_storage_account" "storage" {
  name                     = "storageacc123bad"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"  # BAD: No redundancy

  # BAD: HTTP allowed
  enable_https_traffic_only = false

  # BAD: No minimum TLS version specified
  # BAD: Public blob access enabled by default
  # BAD: No soft delete configured
  # BAD: No network rules
}
