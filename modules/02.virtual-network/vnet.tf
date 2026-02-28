resource "azurerm_virtual_network" "vnet" {
  resource_group_name = var.rgname
  name = var.vnetname
  location = var.vnetlocation
  address_space = var.address_space
}
