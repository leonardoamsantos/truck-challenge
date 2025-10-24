variable "vm_name" {
  description = "Name of the virtual machine."
  type        = string
  default    = "truck-challenge-vm"
}

variable "vm_size" {
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  type        = string
  default = "adminuser"
}

variable "admin_password" {
  type        = string
  sensitive   = true
  default = "password123"
}

variable "resource_group_name" {
  type        = string
  default    = "truck-challenge-rg"
}

variable "location" {
  type        = string
  default     = "eastus"
}

variable "public_ip_allocation_method" {
  type        = string
  default     = "Dynamic"
}

variable "prefix" {
  description = "Prefix for naming resources."
  type        = string
  default     = "truck-challenge"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key."
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}