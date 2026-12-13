data "azurerm_client_config" "current" {}

data "azurerm_kubernetes_cluster" "this" {
  name = var.aks_name
  resource_group_name = var.aks_resource_group_name
}

data "azurerm_container_registry" "this" {
  name = var.container_registry.name
  resource_group_name = var.container_registry.resource_group_name
}

data "azurerm_private_dns_zone" "ui" {
  name                = var.dns_zone.name
  resource_group_name = var.dns_zone.resource_group_name
}