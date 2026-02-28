module "resource-group" {
  source     = "../modules/01.rg"
  rgname     = var.mrgname
  rglocation = var.mlocation
}
module "vnet" {
  depends_on    = [module.resource-group]
  source        = "../modules/02.virtual-network"
  rgname        = var.mrgname
  vnetname      = var.mvnetname
  vnetlocation  = var.mlocation
  address_space = var.maddress_space
}
module "subnet" {
  depends_on          = [module.resource-group, module.vnet]
  source              = "../modules/03.subnet"
  subnetname          = var.msubnetname
  vnetname            = var.mvnetname
  resource_group_name = var.mrgname
  address_prefixes    = var.maddress_prefixes
}
module "pip" {
  depends_on          = [module.resource-group]
  source              = "../modules/04.public_ip"
  pipname             = var.mpipname
  resource_group_name = var.mrgname
  location            = var.mlocation
}

module "vm" {
  depends_on    = [module.subnet]
  source        = "../modules/05.virtual_machine"
  nicname       = var.mnicname
  location      = var.mlocation
  rgname        = var.mrgname
  ipconfig_name = var.mipconfig_name
  vnetname      = var.mvnetname
  subnetname    = var.msubnetname
  vmname        = var.mvmname
} 