output "vm_private_ips" {
  description = "Map of vm key -> private IP"
  value = { for k, nic in azurerm_network_interface.s-nic : k => nic.ip_configuration[0].private_ip_address }
}

output "vm_public_ips" {
  description = "Map of vm key -> public IP (from data.azurerm_public_ip.d-pip)"
  value = { for k, pip in data.azurerm_public_ip.d-pip : k => pip.ip_address }
}