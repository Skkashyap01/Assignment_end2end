module "rg" {
  source = "../../child/rg"
  rg     = var.rg
}

module "vnet" {
  depends_on = [module.rg]
  source     = "../../child/vnet"
  vnet       = var.vnet
}

module "subnet" {
  depends_on = [module.rg, module.vnet]
  source     = "../../child/subnet"
  subnet     = var.subnet
}

module "nic" {
  depends_on = [module.subnet]
  source     = "../../child/nic"
  nic        = var.nic
}

module "vm" {
  depends_on = [module.nic]
  source     = "../../child/vm"
  vm = {
    for key, config in var.vm : key => merge(config, {
      network_interface_id = module.nic.nic_ids[config.nic_key]
    })
  }
}