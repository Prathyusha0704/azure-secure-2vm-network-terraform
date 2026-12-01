output "vm1_public_ip" {
  value = azurerm_public_ip.vm1_pip.ip_address
}

output "vm1_private_ip" {
  value = azurerm_network_interface.vm1_nic.private_ip_address
}

output "vm2_private_ip" {
  value = azurerm_network_interface.vm2_nic.private_ip_address
}

output "vm2_has_public_ip" {
  value = "NO - nic-vm2 has no public IP attached"
}
