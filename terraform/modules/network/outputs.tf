output "nic_id" {
  description = "Network interface resource ID."
  value       = azurerm_network_interface.main.id
}

output "public_ip_address" {
  description = "Public IP address assigned to the VM."
  value       = azurerm_public_ip.main.ip_address
}

