# output "infra_rg_name" {
#   value = azurerm_resource_group.infra.name
# }
#
# output "infra_rg_location" {
#   value = azurerm_resource_group.infra.location
# }

output "podinfo_latest_revision_fqdn" {
  value = azurerm_container_app.podinfo.latest_revision_fqdn
}

output "podinfo_latest_revision_name" {
  value = azurerm_container_app.podinfo.latest_revision_name
}
