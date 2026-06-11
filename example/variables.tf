variable "common_tags" {
  description = "common tags for all the resouces as per Annalect's tagging strategy"
  type        = map(any)
  default     = {}
}

variable "location" {
  description = "Map of location codes to Azure region names"
  type        = map(any)
  default     = {}
}

# Service Principal Authentication
variable "client_id" {
  description = "Azure Service Principal Client ID (Application ID)"
  type        = any
  sensitive   = true
}

variable "client_secret" {
  description = "Azure Service Principal Client Secret"
  type        = any
  sensitive   = true
}

variable "tenant_id" {
  description = "Azure Tenant ID"
  type        = any
  sensitive   = true
}
