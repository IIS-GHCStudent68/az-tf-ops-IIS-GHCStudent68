resource "azurerm_resource_group" "orders" {
  name     = "rg-summit-orders-prod"
  location = "eastus"

  tags = {
    environment = "prod"
    solution    = "orders"
    owner       = "ops-team"
    managed_by  = "terraform"
  }
}