output "vm_public_ip" {
    description = "The public IP address of the virtual machine."
    value       = module.azure-vm-creation.vm_public_ip
}