resource "azurerm_resource_group" "RGind" {
  for_each = var.Rg1
  name     = each.value.name
  location = each.value.location


}
variable "Rg1" {}