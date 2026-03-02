# BAD: Exposing sensitive information in outputs

# BAD: Exposing admin credentials
output "acr_admin_username" {
  value = azurerm_container_registry.acr.admin_username
  # Missing: sensitive = true
}

output "acr_admin_password" {
  value = azurerm_container_registry.acr.admin_password
  # BAD: Password exposed without sensitive flag
}

# BAD: Exposing connection strings
output "storage_connection_string" {
  value = azurerm_storage_account.storage.primary_connection_string
  # Missing: sensitive = true
}

# BAD: Hardcoded secret in output
output "hardcoded_secret" {
  value = local.admin_password
}
