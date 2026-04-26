output "sql_server_name" {
  description = "SQL logical server name."
  value       = azurerm_mssql_server.main.name
}

output "sql_database_name" {
  description = "SQL database name."
  value       = azurerm_mssql_database.main.name
}

output "sql_fully_qualified_domain_name" {
  description = "SQL server fully qualified domain name."
  value       = azurerm_mssql_server.main.fully_qualified_domain_name
}
