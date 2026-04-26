variable "location" {
  description = "Azure region for all network resources."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name."
  type        = string
}

variable "network_name" {
  description = "Virtual network name."
  type        = string
}

variable "subnet_name" {
  description = "Subnet name."
  type        = string
}

variable "nsg_name" {
  description = "Network security group name."
  type        = string
}

variable "public_ip_name" {
  description = "Public IP resource name."
  type        = string
}

variable "nic_name" {
  description = "Network interface name."
  type        = string
}

variable "admin_source_cidr" {
  description = "CIDR allowed to access the VM over SSH."
  type        = string
}

