locals {
  # summit-orders-dev
  name_prefix = "${var.org}-${var.solution}-${var.environment}"

  # stsummitordersdev + your suffix. Storage account names allow no hyphens,
  # so strip them out rather than maintaining a second naming variable.
  storage_account_name = "st${replace(local.name_prefix, "-", "")}${var.storage_name_suffix}"

  # Applied to everything. One definition means one spelling.
  tags = {
    environment = var.environment
    solution    = var.solution
    owner       = var.owner
    managed_by  = "terraform"
  }

  # Dev gets the cheapest redundancy; anything else gets zone redundancy.
  storage_replication_type = var.environment == "prod" ? "GRS" : "LRS"
}