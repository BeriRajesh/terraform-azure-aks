output "aks_id" {
  description = "The `azurerm_kubernetes_cluster`'s id."
  value       = azurerm_kubernetes_cluster.main.id
}

# output "aks_identity_principal_id" {
#   description = "The principal ID of the AKS managed identity"
#   value       = var.identity_type == "UserAssigned" ? (
#     length(var.user_assigned_identity_ids) > 0 ? null : azurerm_user_assigned_identity.aks_identity[0].principal_id
#   ) : azurerm_kubernetes_cluster.main.identity[0].principal_id
# }

# output "aks_identity_id" {
#   description = "The ID of the AKS managed identity"
#   value       = var.identity_type == "UserAssigned" ? (
#     length(var.user_assigned_identity_ids) > 0 ? var.user_assigned_identity_ids[0] : azurerm_user_assigned_identity.aks_identity[0].id
#   ) : null
# }
