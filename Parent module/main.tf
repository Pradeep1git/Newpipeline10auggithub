module "rg" {
  source = "../Childmodule/RG"
  Rg1    = var.Rg1
}

module "vnet" {
  depends_on = [module.rg]
  source     = "../Childmodule/Vnet"
  vnet       = var.vnet
}

module "subnet" {
  depends_on = [module.vnet]
  source     = "../Childmodule/Subnet"
  subnet     = var.subnet
}

module "pip" {
  depends_on = [module.rg]
  source     = "../Childmodule/PIP"
  pip        = var.pip

}

