locals {
  tf_backend_sa_name = var.tf_storage_account_name
}

resource "azurerm_storage_account" "tf_backend" {
  name                            = local.tf_backend_sa_name
  resource_group_name             = azurerm_resource_group.infra.name
  location                        = var.location
  account_tier                    = "Standard"
  account_replication_type        = "RAGRS"
  allow_nested_items_to_be_public = false
}

resource "azurerm_storage_container" "storage_container" {
  name                 = "tfstate"
  storage_account_id   = azurerm_storage_account.tf_backend.id
  container_access_type = "private"
}
