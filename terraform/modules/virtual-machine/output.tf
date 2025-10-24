output "vm_public_ip" {
  description = "The public IP address of the virtual machine."
  value       = azurerm_public_ip.main.ip_address
}

output "vm_id" {
  description = "The ID of the virtual machine."
  value       = azurerm_linux_virtual_machine.main.id
}

output "vm_name" {
  description = "The name of the virtual machine."
  value       = azurerm_linux_virtual_machine.main.name
}
