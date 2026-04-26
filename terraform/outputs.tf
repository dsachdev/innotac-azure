output "resource_group_name" {
  description = "Name of the Azure resource group."
  value       = azurerm_resource_group.main.name
}

output "vm_public_ip_address" {
  description = "Public IP address of the Linux VM."
  value       = module.network.public_ip_address
}

output "vm_connection_target" {
  description = "Convenient SSH connection target."
  value       = "ssh ${var.vm_admin_username}@${module.network.public_ip_address}"
}

output "sql_server_name" {
  description = "Name of the Azure SQL logical server."
  value       = module.sql.sql_server_name
}

output "sql_database_name" {
  description = "Name of the Azure SQL database."
  value       = module.sql.sql_database_name
}

output "sql_fully_qualified_domain_name" {
  description = "Azure SQL fully qualified domain name."
  value       = module.sql.sql_fully_qualified_domain_name
}

output "sql_connection_string_example" {
  description = "Example SQL connection string with the password left as a runtime placeholder."
  value       = "Server=tcp:${module.sql.sql_fully_qualified_domain_name},1433;Initial Catalog=${module.sql.sql_database_name};Persist Security Info=False;User ID=${var.sql_admin_username};Password=<provide-at-runtime>;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
}

