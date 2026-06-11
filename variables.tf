variable "resource_group_name" {
  description = "The name of the existing resource group"
  type        = any
  default     = null
}

variable "kubernetes_cluster_name" {
  description = "The name of the AKS Kubernetes cluster"
  type        = any
  default     = null
}

variable "dns_prefix" {
  description = "DNS prefix for the AKS cluster"
  type        = any
  default     = null
}

variable "kubernetes_version" {
  description = "The version of Kubernetes to use for the AKS cluster"
  type        = any
  default     = null # "1.24.3"
}

variable "local_account_disabled" {
  description = "Whether local accounts should be disabled on the AKS cluster"
  type        = any
  default     = null # true
}

variable "private_cluster_enabled" {
  description = "Enable private AKS cluster"
  type        = any
  default     = null # true
}

variable "private_cluster_public_fqdn_enabled" {
  description = "Enable public FQDN for private AKS cluster"
  type        = any
  default     = null # true
}

variable "oidc_issuer_enabled" {
  description = "Enable OIDC issuer URL"
  type        = any
  default     = null # true
}

variable "workload_identity_enabled" {
  description = "Enable workload identity"
  type        = any
  default     = null # true
}

variable "image_cleaner_enabled" {
  description = "Enable image cleaner"
  type        = any
  default     = null # true
}

variable "image_cleaner_interval_hours" {
  description = "Interval in hours for image cleaner to run"
  type        = any
  default     = null # 24
}

variable "sku_tier" {
  description = "The SKU tier of the AKS cluster (e.g., Free, Paid, Premium)"
  type        = any
  default     = null # "Premium"
}

variable "support_plan" {
  description = "The support plan for the AKS cluster"
  type        = any
  default     = null # "AKSLongTermSupport"
}

variable "log_analytics_workspace_id" {
  description = "Log Analytics Workspace resource ID for Azure Monitor integration"
  type        = any
  default     = null
}


# variable "container_registry_id" {
#   description = "(Optional) The resource Id of Azure Container Registry."
#   type        = string
# }

variable "network_plugin" {
  description = "The network plugin to use (e.g., azure, kubenet)"
  type        = any
  default     = null # "azure"
}

variable "network_plugin_mode" {
  description = "The network plugin mode (e.g., overlay, bridge)"
  type        = any
  default     = null # "overlay"
}

variable "load_balancer_sku" {
  description = "SKU for the load balancer (e.g., standard)"
  type        = any
  default     = null # "standard"
}

variable "outbound_type" {
  description = "Outbound type for network profile (e.g., userDefinedRouting, managedNATGateway)"
  type        = any
  default     = null # "userDefinedRouting"
}

variable "service_cidr" {
  description = "CIDR for the Kubernetes services"
  type        = any
  default     = null # "10.0.0.0/16"
}

variable "dns_service_ip" {
  description = "DNS service IP address"
  type        = any
  default     = null # "10.0.0.10"
}

variable "azure_rbac_enabled" {
  description = "Enable Azure RBAC for AKS"
  type        = any
  default     = null # true
}

variable "tenant_id" {
  description = "Azure Active Directory tenant ID"
  type        = any
  default     = null
}

variable "identity_type" {
  description = "The type of managed identity to use (SystemAssigned or UserAssigned)"
  type        = any
  default     = null # "SystemAssigned"
}

variable "user_assigned_identity_ids" {
  description = "Optional list of user-assigned identity IDs to attach when identity_type = \"UserAssigned\""
  type        = any  # list(string)
  default     = null # []
}

variable "default_node_pool_name" {
  description = "Name of the default node pool"
  type        = any
  default     = null # "default"
}

variable "node_count" {
  description = "Number of nodes in the node pool"
  type        = any
  default     = null # 3
}

variable "node_vm_size" {
  description = "VM size for default node pool"
  type        = any
  default     = null
}

variable "zones" {
  description = "Availability zones to deploy the AKS nodes"
  type        = any  #list(string)
  default     = null # ["1"]
}

variable "aks_subnet_id" {
  description = "Subnet ID where AKS nodes will be deployed"
  type        = any
  default     = null
}

variable "tags" {
  description = "Tags to apply to the AKS resources"
  type        = any  # map(string)
  default     = null # {}
}

variable "usernode_pool" {
  description = "Name of the user node pool"
  type        = any
  default     = null # "workerpool"
}

variable "vm_size" {
  description = "VM size for user node pool"
  type        = any
  default     = null
}

variable "container_registry_name" {
  description = "Name of the Azure Container Registry"
  type        = any
  default     = null
}

variable "sku" {
  description = "SKU for Azure Container Registry"
  type        = any
  default     = null # "Standard"
}

variable "node_os_upgrade_channel" {
  description = "The upgrade channel for node OS."
  type        = any
  default     = null # "SecurityPatch"
}

variable "admin_group_object_ids" {
  description = "List of Azure AD admin group object IDs."
  type        = any  #list(string)
  default     = null # ["93c77ab1-70b3-46a1-a05c-1f11975c7d03"]
}

variable "secret_rotation_enabled" {
  description = "Enable secret rotation for key vault."
  type        = any
  default     = null # false
}

variable "secret_rotation_interval" {
  description = "Secret rotation interval."
  type        = any
  default     = null # "2m"
}

# variable "maintenance_window_node_os" {
#   description = "List of maintenance window configurations for node OS."
#   type        = any
#   default     = null # [{ day_of_month = 0, day_of_week = "Sunday", duration = 8, frequency = "RelativeMonthly", interval = 1, start_date = "2025-09-04T00:00:00Z", start_time = "00:00", utc_offset = "+00:00", week_index = "First" }]
# }

variable "maintenance_window_node_os" {
  description = "List of maintenance window configurations for node OS."
  type = list(object({
    day_of_month = number
    day_of_week  = string
    duration     = number
    frequency    = string
    interval     = number
    start_date   = string
    start_time   = string
    utc_offset   = string
    week_index   = string
  }))
  default = [
    {
      day_of_month = 0
      day_of_week  = "Sunday"
      duration     = 8
      frequency    = "RelativeMonthly"
      interval     = 1
      start_date   = "2025-09-04T00:00:00Z"
      start_time   = "00:00"
      utc_offset   = "+00:00"
      week_index   = "First"
    }
  ]
}

variable "os_sku" {
  description = "Node OS SKU."
  type        = any
  default     = null # "Ubuntu"
}

variable "monitor_metrics_enabled" {
  description = "Enable Azure Monitor managed service for Prometheus metrics collection"
  type        = any
  default     = null
}

variable "oms_agent_enabled" {
  description = "Enable OMS agent for Log Analytics integration"
  type        = any
  default     = null
}

variable "prometheus_addon_enabled" {
  description = "Enable Prometheus add-on for metrics collection and monitoring"
  type        = any
  default     = null
}

variable "managed_grafana_enabled" {
  description = "Enable Azure Managed Grafana integration for visualization and dashboards"
  type        = any
  default     = null
}

variable "node_pools" {
  description = "Additional node pools configuration for the AKS cluster"
  type        = any
  default     = null
}
