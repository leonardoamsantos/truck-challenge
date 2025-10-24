module "azure-vm-creation" {
  source = "./modules/virtual-machine"

  vm_name                    = var.vm_name
  vm_size                    = var.vm_size
  admin_username             = var.admin_username
  admin_password             = var.admin_password
  resource_group_name        = var.resource_group_name
  location                   = var.location
  
  public_ip_allocation_method = var.public_ip_allocation_method

}

resource "local_file" "ansible_inventory" {
  content = <<EOF
    [webservers]
    azure_vm ansible_host={module.azure-vm-creation.vm_public_ip}
    [webserver:vars]
    admin_user    = {var.admin_username}
    ssh_key_path  = {var.ssh_private_key_path}
EOF
  
  filename = "../ansible/hosts.ini"
  depends_on = [module.azure-vm-creation]
}