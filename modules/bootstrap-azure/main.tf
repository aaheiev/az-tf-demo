resource "azurerm_resource_group" "infra" {
  name     = var.infra_rg_name
  location = var.location
  tags = {
    "project" = "https://github.com/aaheiev/az-tf-demo"
  }
}
