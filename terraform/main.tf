locals {
  normalized_prefix   = lower(var.resource_prefix)
  resource_group_name = "rg-${local.normalized_prefix}-${var.location}"
  network_name        = "${local.normalized_prefix}-vnet"
  subnet_name         = "${local.normalized_prefix}-subnet"
  nsg_name            = "${local.normalized_prefix}-nsg"
  public_ip_name      = "${local.normalized_prefix}-pip"
  nic_name            = "${local.normalized_prefix}-nic"
  vm_name             = "${local.normalized_prefix}-vm"
  sql_server_seed     = "${local.normalized_prefix}sql${substr(md5("${data.azurerm_client_config.current.subscription_id}-${local.resource_group_name}"), 0, 10)}"
  sql_server_name     = substr(local.sql_server_seed, 0, 63)
  sql_database_name   = "${local.normalized_prefix}-sqldb"
}

data "azurerm_client_config" "current" {}

resource "azurerm_resource_group" "main" {
  name     = local.resource_group_name
  location = var.location
}

module "network" {
  source = "./modules/network"

  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  network_name        = local.network_name
  subnet_name         = local.subnet_name
  nsg_name            = local.nsg_name
  public_ip_name      = local.public_ip_name
  nic_name            = local.nic_name
  admin_source_cidr   = var.admin_source_cidr
}

module "vm" {
  source = "./modules/vm"

  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  vm_name             = local.vm_name
  nic_id              = module.network.nic_id
  vm_admin_username   = var.vm_admin_username
  vm_ssh_public_key   = var.vm_ssh_public_key
  vm_size             = var.vm_size
  vm_image_publisher = var.vm_image_publisher
  vm_image_offer      = var.vm_image_offer
  vm_image_sku        = var.vm_image_sku
  vm_image_version    = var.vm_image_version
}

module "sql" {
  source = "./modules/sql"

  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  sql_server_name     = local.sql_server_name
  sql_database_name   = local.sql_database_name
  sql_admin_username  = var.sql_admin_username
  sql_admin_password  = var.sql_admin_password
  sql_firewall_rules  = var.sql_firewall_rules
}
