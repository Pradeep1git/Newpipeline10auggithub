
variable "nic"{}
resource "azurerm_network_interface" "nic1"{
    for_each = var.nic
    name = each.value.nic_name
    location = each.value.location
    resource_group_name = each.value.resource_group_name
    ip_configuration {
      name = each.value.ip_configuration_name
      private_ip_address_allocation = each.value.private_ip_address_allocation
      subnet_id = data.azurerm_subnet.subnet[each.key].id
    
      }
}

data "azurerm_subnet" "subnet"{
    for_each = var.nic
    name = each.value.subnet_name
    virtual_network_name = each.value.virtual_network_name
    resource_group_name = each.value.resource_group_name
}

