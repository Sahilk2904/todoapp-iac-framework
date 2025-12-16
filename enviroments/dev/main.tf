module "sahil-rg" {
  source = "../../modules/resource_group"
  rgs    = var.rgs
}
module "sk-vnet" {
  depends_on = [module.sahil-rg]
  source     = "../../modules/azure_networking"
  vnet       = var.networks
}
module "Public-ip" {
  depends_on = [module.sk-vnet, module.sahil-rg]
  source     = "../../modules/Public-IP"
  public-ip  = var.public-ips
}

module "Key_vault" {
  depends_on = [module.sahil-rg]
  source     = "../../modules/Key_vaults"
  key_vaults = var.key_vaults
}

module "s-vm" {
  depends_on = [module.Public-ip, module.sahil-rg, module.Key_vault]
  source     = "../../modules/azure_compute"
  vms        = var.vms

}
