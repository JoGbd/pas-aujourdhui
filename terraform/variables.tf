variable "tenant_id" {
  description = "Azure AD Tenant ID"
  type        = string
  default     = "c1ff101c-18d4-4d8a-a329-71e20f6ee5a8"
}

variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
  default     = "9375c9d5-5756-44f6-912c-81d84e317e52"
}

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "francecentral"
}

variable "storage_account_name" {
  description = "Name of the storage account (must be globally unique, 3-24 chars, lowercase alphanumeric only)"
  type        = string
  default     = "stpasaujourdhui"
}
