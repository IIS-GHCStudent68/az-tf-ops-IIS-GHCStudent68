# ---------------------------------------------------------------------------
# Compute. subnet_id comes straight out of the network module's output.
# ---------------------------------------------------------------------------
module "app_vm" {
  source = "git::https://github.com/Innovation-In-Software/az-tf-ops-modules.git//linux-vm?ref=v1.1.0"

  name_prefix         = local.name_prefix
  resource_group_name = azurerm_resource_group.orders.name
  location            = var.location
  subnet_id           = module.network.subnet_ids["app"]

  vm_size        = var.vm_size
  admin_password = var.vm_admin_password

  tags = merge(local.tags, { role = "app-server" })
}
