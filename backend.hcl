locals {
  resource_group_name  = "azure-infra"
  storage_account_name = "azureinfra2185"
}

remote_state {
  backend = "azurerm"
  generate = {
    path      = "_backend.tf"
    if_exists = "overwrite_terragrunt"
  }
  config = {
    resource_group_name  = local.resource_group_name
    storage_account_name = local.storage_account_name
    container_name       = "tfstate"
    key                  = "${get_path_from_repo_root()}/tf.state"
    subscription_id      = get_env("ARM_SUBSCRIPTION_ID")
    tenant_id            = get_env("ARM_TENANT_ID")
  }
}
