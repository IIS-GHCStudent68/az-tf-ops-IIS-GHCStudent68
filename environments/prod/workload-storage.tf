# ---------------------------------------------------------------------------
# Storage.
# ---------------------------------------------------------------------------
module "storage" {
  source = "git::https://github.com/Innovation-In-Software/az-tf-ops-modules.git//storage?ref=v1.1.0"

  name_prefix         = local.name_prefix
  name_suffix         = var.storage_name_suffix
  resource_group_name = azurerm_resource_group.orders.name
  location            = var.location
  replication_type    = var.storage_replication_type

  containers = {
    "orders-data" = { access_type = "private" }
    "orders-logs" = { access_type = "private" }
  }

  tags = local.tags
}