locals {
  stack = "${var.env}-${var.app_name}-${azurerm_resource_group.app_env.location}"
  default_tags = {
    environment = var.env
    app         = var.app_name
    project     = "https://github.com/aaheiev/az-tf-demo"
  }
}

data "azurerm_log_analytics_workspace" "main" {
  name                = var.log_analytics_ws_name
  resource_group_name = var.log_analytics_ws_rg_name
}

resource "azurerm_resource_group" "app_env" {
  name     = "rg-${var.env}-apps"
  location = var.location
  tags     = local.default_tags
}

resource "azurerm_container_app_environment" "app_env" {
  name                       = "${var.env}-${azurerm_resource_group.app_env.location}"
  location                   = azurerm_resource_group.app_env.location
  resource_group_name        = azurerm_resource_group.app_env.name
  log_analytics_workspace_id = data.azurerm_log_analytics_workspace.main.id
  tags                       = local.default_tags
}

resource "azurerm_user_assigned_identity" "podinfo" {
  location            = azurerm_resource_group.app_env.location
  name                = "${var.env}-podinfo"
  resource_group_name = azurerm_resource_group.app_env.name
}

resource "azurerm_container_app" "podinfo" {
  name                         = "${var.env}-${var.app_name}"
  container_app_environment_id = azurerm_container_app_environment.app_env.id
  resource_group_name          = azurerm_resource_group.app_env.name
  revision_mode                = "Single"

  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.podinfo.id]
  }

  # # https://stackoverflow.com/questions/77041834/azure-container-apps-and-terraform-issue
  # registry {
  #   server = "docker.io"
  # }

  ingress {
    allow_insecure_connections = false
    external_enabled           = true
    target_port                = 9898
    traffic_weight {
      percentage      = 100
      latest_revision = true
    }
  }

  template {
    max_replicas = 5
    min_replicas = 2
    container {
      name   = "podinfo"
      image  = "docker.io/stefanprodan/podinfo:6.9.2"
      cpu    = 0.25
      memory = "0.5Gi"
    }
  }

  tags = local.default_tags
}
