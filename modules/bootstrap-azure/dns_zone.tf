resource "azurerm_dns_zone" "main_dns" {
  name                = var.dns_zone
  resource_group_name = azurerm_resource_group.infra.name
}

# import {
#   id = "/subscriptions/${var.subscription_id}/resourceGroups/${var.infra_rg_name}/providers/Microsoft.Network/dnsZones/${var.dns_zone}"
#   to = azurerm_dns_zone.main_dns
# }
