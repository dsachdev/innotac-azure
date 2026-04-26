variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "eastus"
}

variable "resource_prefix" {
  description = "Short prefix used for resource naming."
  type        = string
  default     = "azfree"

  validation {
    condition     = length(var.resource_prefix) >= 2 && length(var.resource_prefix) <= 12 && can(regex("^[a-z0-9-]+$", var.resource_prefix))
    error_message = "resource_prefix must be 2-12 characters and contain only lowercase letters, numbers, and hyphens."
  }
}

variable "admin_source_cidr" {
  description = "CIDR allowed to access the VM over SSH."
  type        = string
}

variable "vm_admin_username" {
  description = "Linux VM admin username."
  type        = string
}

variable "vm_ssh_public_key" {
  description = "SSH public key for Linux VM access."
  type        = string
  sensitive   = true
}

variable "sql_admin_username" {
  description = "SQL administrator username."
  type        = string
}

variable "sql_admin_password" {
  description = "SQL administrator password."
  type        = string
  sensitive   = true
}

variable "sql_firewall_rules" {
  description = "Optional firewall rules for approved SQL clients."
  type = list(object({
    name             = string
    start_ip_address = string
    end_ip_address   = string
  }))
  default = []
}

variable "vm_size" {
  description = "Virtual machine size."
  type        = string
  default     = "Standard_B1s"
}

variable "vm_image_publisher" {
  description = "Publisher for the Linux VM image."
  type        = string
  default     = "Canonical"
}

variable "vm_image_offer" {
  description = "Offer for the Linux VM image."
  type        = string
  default     = "0001-com-ubuntu-server-jammy"
}

variable "vm_image_sku" {
  description = "SKU for the Linux VM image."
  type        = string
  default     = "22_04-lts-gen2"
}

variable "vm_image_version" {
  description = "Version for the Linux VM image."
  type        = string
  default     = "latest"
}
