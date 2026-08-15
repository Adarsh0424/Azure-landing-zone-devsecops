module "resource_groups" {
  source          = "../../modules/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "virtual_network" {
  source           = "../../modules/azurerm_virtual_network"
  virtual_networks = var.virtual_networks
  depends_on       = [module.resource_groups]
}

module "subnets" {
  source     = "../../modules/azurerm_subnet"
  subnets    = var.subnets
  depends_on = [module.virtual_network]
}

module "public_ips" {
  source     = "../../modules/azurerm_public_ip"
  public_ips = var.public_ips
  depends_on = [module.resource_groups]
}

module "nics" {
  source     = "../../modules/azurerm_network_interface"
  nics       = var.nics
  subnet_ids = module.subnets.subnet_ids
  depends_on = [module.subnets]
}
