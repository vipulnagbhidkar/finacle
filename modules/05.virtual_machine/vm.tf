
data "azurerm_subnet" "subnetdata" {
  name                 = var.subnetname
  virtual_network_name = var.vnetname
  resource_group_name  = var.rgname
}
data "azurerm_key_vault" "finkv" {
  name                = "finaclekv"
  resource_group_name = "finacle-kv"
}
data "azurerm_key_vault_secret" "nprodpasswd" {
  name         = "nprodpassword"
  key_vault_id = data.azurerm_key_vault.finkv.id
}
resource "azurerm_network_interface" "nic" {
    name = var.nicname
    location = var.location
    resource_group_name = var.rgname
  ip_configuration {
    name = var.ipconfig_name
    subnet_id = data.azurerm_subnet.subnetdata.id
    private_ip_address_allocation = "Dynamic"
    }
}

resource "azurerm_linux_virtual_machine" "vm" {
  name                = var.vmname
  resource_group_name = var.rgname
  location            = var.location
  size                = "Standard_F2"
  admin_username      = "adminuser"
  admin_password = data.azurerm_key_vault_secret.nprodpasswd.value
  disable_password_authentication = false
  network_interface_ids = [
    azurerm_network_interface.nic.id
  ]


  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}