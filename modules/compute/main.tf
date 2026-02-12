resource "azurerm_linux_virtual_machine" "vm" {
  name                = "vm-EI"
  location            = azurerm_resource_group.EI_DevOps_Azure.location
  resource_group_name = azurerm_resource_group.EI_DevOps_Azure.name
  size                = localocal.vm_size_[terraform.workspace]
  network_interface_ids = [azurerm_network_interface.nic.id]

  admin_username = var.admin_username

  admin_ssh_key {
    username   = var.admin_username
    public_key = file(var.ssh_public_key_path)
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "22_04-lts"
    version   = "latest"
  }

  # Diagnostics série (facultatif)
  boot_diagnostics {
    storage_account_uri = null
  }
}