resource "azurerm_storage_account" "orders" {
  name                     = local.storage_account_name
  resource_group_name      = azurerm_resource_group.orders.name
  location                 = azurerm_resource_group.orders.location
  account_tier             = "Standard"
  account_replication_type = local.storage_replication_type
  min_tls_version          = "TLS1_2"
  tags                     = local.tags
}

# One block, however many containers the variable lists.
resource "azurerm_storage_container" "this" {
  for_each = var.storage_containers

  name                  = each.key
  storage_account_id    = azurerm_storage_account.orders.id
  container_access_type = each.value.access_type
}