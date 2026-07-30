
resource "azurerm_virtual_network" "orders" {
  name                = "vnet-${local.name_prefix}"
  resource_group_name = azurerm_resource_group.orders.name
  location            = azurerm_resource_group.orders.location
  address_space       = var.vnet_address_space
  tags                = local.tags
}

resource "azurerm_subnet" "app" {
  name                 = "snet-app"
  resource_group_name  = azurerm_resource_group.orders.name
  virtual_network_name = azurerm_virtual_network.orders.name

  # Carve the first /24 out of whatever address space this environment uses,
  # instead of hardcoding it in two places that can disagree.
  address_prefixes = [cidrsubnet(var.vnet_address_space[0], 8, 1)]
}
