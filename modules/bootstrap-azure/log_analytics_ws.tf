resource "azurerm_log_analytics_workspace" "main" {
  name                = var.log_analytics_ws_name
  location            = azurerm_resource_group.infra.location
  resource_group_name = azurerm_resource_group.infra.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

# import {
#   id = "/subscriptions/${var.subscription_id}/resourceGroups/${var.infra_rg_name}/providers/Microsoft.OperationalInsights/workspaces/${var.log_analytics_ws_name}"
#   to = azurerm_log_analytics_workspace.main
# }
