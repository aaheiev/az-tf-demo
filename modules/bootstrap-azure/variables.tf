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

variable "infra_rg_name" {
  type = string
}

variable "tf_storage_account_name" {
  type = string
}

variable "dns_zone" {
  type = string
}

variable "log_analytics_ws_name" {
  type    = string
  default = "azure-infra"
}
