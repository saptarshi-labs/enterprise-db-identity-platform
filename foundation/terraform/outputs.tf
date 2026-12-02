output "resource_group_name" {
  description = "Resource group holding all lab resources."
  value       = azurerm_resource_group.rg_lab.name
}

output "control_vm_public_ip" {
  description = "Public IP of the control VM."
  value       = azurerm_public_ip.pip_vm_control.ip_address
}

output "control_vm_private_ip" {
  description = "Private IP of the control VM inside the lab network."
  value       = azurerm_network_interface.nic_vm_control.private_ip_address
}

output "ssh_command" {
  description = "Command to SSH into the control VM."
  value       = "ssh ${var.admin_user_name}@${azurerm_public_ip.pip_vm_control.ip_address}"
}