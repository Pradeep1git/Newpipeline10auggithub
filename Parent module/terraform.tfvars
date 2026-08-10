Rg1 = {
  RG = {
    name     = "RGindia"
    location = "East US"
  }
}
vnet = {
  VNET = {
    name                = "VNetindia"
    location            = "East US"
    resource_group_name = "RGindia"
    address_space       = ["10.0.0.0/16"]
  }
}
subnet = {
  SUBNET = {
    name                 = "Subnetindia"
    resource_group_name  = "RGindia"
    virtual_network_name = "VNetindia"
    address_prefixes     = ["10.0.1.0/24"]
  }
}
pip = {
  PIP = {
    name                = "PIPindia"
    location            = "East US"
    resource_group_name = "RGindia"
    allocation_method   = "Static"
  }
}
nic = {
  nic01 = {
    nic_name                      = "nic01"
    location                      = "East US"
    resource_group_name           = "RGindia"
    pip_name                      = "PIPindia"
    ip_configuration_name         = "nic_ipconfig"
    private_ip_address_allocation = "Dynamic"
    subnet_name                   = "Subnetindia"
    virtual_network_name          = "VNetindia"
  }
}



