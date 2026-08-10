module "rg" {
  source = "../childmodule/RG"
  Rg1    = var.Rg1
}

module "vnet" {
  depends_on = [module.rg]
  source     = "../childmodule/Vnet"
  vnet       = var.vnet
}

module "subnet" {
  depends_on = [module.vnet]
  source     = "../childmodule/Subnet"
  subnet     = var.subnet
}

module "pip" {
  depends_on = [module.rg]
  source     = "../childmodule/PIP"
  pip        = var.pip

}

module "nic" {
  depends_on = [module.rg, module.vnet, module.subnet, module.pip]
  source     = "../childmodule/NIC"
  nic        = var.nic
}