variable "subscription_id" {
  type        = string
  description = "Azure Subscription ID"
}

variable "tenant_id" {
  type        = string
  description = "Azure tenant ID"
}

variable "location" {
  type        = string
  description = "Azure region where resources will be deployed"
  default     = "Sweden Central"
}

variable "app_name" {
  description = "Application that we want to deploy"
  type        = string
  default     = "podinfo"
}

variable "env" {
  description = "Application env"
  type        = string
  default     = "dev"
}

variable "log_analytics_ws_name" {}

variable "log_analytics_ws_rg_name" {}

# variable "infra_rg_name" {
#   type = string
# }
#
# variable "dns_zone" {
#   type = string
# }
#
# variable "log_analytics_ws_name" {
#   type    = string
#   default = "azure-infra"
# }
