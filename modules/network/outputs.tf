output "azure_network_public_ip" {
  description = "The public IP address of the Azure network"
  value       = azurerm_public_ip.public-ip.ip_address
}

output "azure_network_private_ip" {
  description = "The private IP address of the Azure network"
  value       = azurerm_network_interface.nic.private_ip_address
}