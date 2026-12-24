resource "azurerm_subnet" "subnet1" {
  name                 = "frontend-subnet"
  resource_group_name  = each.value.resource_group.name
  virtual_network_name = each.value.virtual_network.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_subnet" "subnet2" {
  name                 = "backend-subnet"
  resource_group_name  = each.value.resource_group.name
  virtual_network_name = each.value.virtual_network.name
  address_prefixes     = ["10.0.2.0/24"]
}