include "azure" {
  path = find_in_parent_folders("azure.hcl")
}

include "backend" {
  path = find_in_parent_folders("backend.hcl")
}

include "environment" {
  path   = find_in_parent_folders("environment.hcl")
  expose = true
}

# locals {
#   backend_file_vars       = read_terragrunt_config(find_in_parent_folders("backend.hcl"))
#   infra_rg_name           = local.backend_file_vars.locals.resource_group_name
#   tf_storage_account_name = local.backend_file_vars.locals.storage_account_name
# }
#
# inputs = {
#   infra_rg_name           = local.infra_rg_name
#   tf_storage_account_name = local.tf_storage_account_name
# }

terraform {
  source = "${get_path_to_repo_root()}/modules/azure-apps"
}
