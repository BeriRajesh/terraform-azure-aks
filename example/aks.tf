module "aks" {
  source                  = "/Users/rajesh.beri/Desktop/Kubernetes/aks-annalect-module-poc"
  resource_group_name     = "ANN-MUE1-RG01-DEV-AKS"
  kubernetes_cluster_name = "annmue1dev-aks"
  dns_prefix              = "annmue1dev-dns"
  sku_tier                = "Premium"
  support_plan            = "KubernetesOfficial"
  zones                   = []
  kubernetes_version      = "1.32.6"
  local_account_disabled  = true
  node_os_upgrade_channel = "None"
  maintenance_window_node_os = [
    {
      day_of_month = 0
      day_of_week  = "Sunday"
      duration     = 8
      frequency    = "RelativeMonthly"
      interval     = 1
      start_date   = "2025-09-26T00:00:00Z"
      start_time   = "00:00"
      utc_offset   = "+00:00"
      week_index   = "First"
  }]

  admin_group_object_ids = [
    "43002588-0df5-4642-9d3f-cc664a708fbc"
  ]
  azure_rbac_enabled = true
  tenant_id          = "41eb501a-f671-4ce0-a5bf-b64168c3705f"

  private_cluster_enabled             = true
  private_cluster_public_fqdn_enabled = true
  oidc_issuer_enabled                 = true
  workload_identity_enabled           = true
  image_cleaner_enabled               = false
  #  image_cleaner_interval_hours        = 24

  #monitor_metrics_enabled            = true
  oms_agent_enabled        = true
  prometheus_addon_enabled = true
  managed_grafana_enabled  = true

  log_analytics_workspace_id = "/subscriptions/22166e93-ca89-4b2b-8c93-10ad0d60d498/resourceGroups/ann-mue1-rg01-dev-paas/providers/Microsoft.OperationalInsights/workspaces/annmue1pocdevaks-la"

  network_plugin             = "azure"
  network_plugin_mode        = "overlay"
  load_balancer_sku          = "standard"
  outbound_type              = "userDefinedRouting"
  service_cidr               = "10.0.3.0/24"
  dns_service_ip             = "10.0.3.10"
  identity_type              = "UserAssigned"
  user_assigned_identity_ids = ["/subscriptions/22166e93-ca89-4b2b-8c93-10ad0d60d498/resourceGroups/ANN-MUE1-RG01-DEV-AKS/providers/Microsoft.ManagedIdentity/userAssignedIdentities/annmue1dev-aks-agentpool-02"]
  default_node_pool_name     = "systempool"
  node_count                 = 1
  #  node_vm_size           = "Standard_A4_v2"
  node_vm_size = "standard_dc2as_v5"

  aks_subnet_id = "/subscriptions/22166e93-ca89-4b2b-8c93-10ad0d60d498/resourceGroups/ANN-MUE1-RG01-DEV-NET/providers/Microsoft.Network/virtualNetworks/ANN-MUE1-RG01-DEV-NET-VN01/subnets/ANN-MUE1-RG01-DEV-NET-VN01-AKSPRIVATE-sn"

  secret_rotation_enabled  = false
  secret_rotation_interval = "2m"

  #node_resource_group = "ANN-MUE1-MRG01-DEV-AKS"

  # usernode_pool = "nodepool1"
  # vm_size       = "standard_dc2as_v5"
  # os_sku        = "Ubuntu"
  container_registry_name = "annmue1devacr"
  sku                     = "Standard"

  node_pools = {
    nodepool1 = {
      vm_size               = "standard_dc2as_v5"
      auto_scaling_enabled  = true
      os_disk_size_gb       = 50
      os_disk_type          = "Managed"
      node_count            = 2
      min_count             = 2
      max_count             = 5
      availability_zones    = ["1", "2", "3"]
      enable_node_public_ip = false # if set to true node_public_ip_prefix_id is required
      #node_public_ip_prefix_id = module.public-ip-prefix.prefix_id[0]
      node_labels            = { "workload" = "example-public" }
      node_taints            = ["workload=example:NoSchedule"]
      enable_host_encryption = false
      max_pods               = 50
    }
  }
  tags = local.tags
}