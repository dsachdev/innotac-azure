output "vm_id" {
  description = "Virtual machine resource ID."
  value       = azurerm_linux_virtual_machine.main.id
}

output "vm_name" {
  description = "Virtual machine name."
  value       = azurerm_linux_virtual_machine.main.name
}

