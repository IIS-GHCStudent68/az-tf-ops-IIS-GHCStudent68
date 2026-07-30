module "network" {
  source = "git::https://github.com/Innovation-In-Software/az-tf-ops-modules.git//network?ref=v1.1.0"

  name_prefix         = local.name_prefix
  resource_group_name = azurerm_resource_group.orders.name
  location            = var.location
  address_space       = var.vnet_address_space

  subnets = {
    app  = { address_prefix = cidrsubnet(var.vnet_address_space[0], 8, 1) }
    data = { address_prefix = cidrsubnet(var.vnet_address_space[0], 8, 2) }
  }

  inbound_rules = {
    AllowSSHFromAdmin = {
      priority               = 100
      protocol               = "Tcp"
      destination_port_range = "22"
      source_address_prefix  = var.allowed_ssh_source
    }
  }

  tags = local.tags
}