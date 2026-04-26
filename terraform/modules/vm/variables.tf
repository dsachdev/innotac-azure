variable "location" {
  description = "Azure region for the VM resources."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name."
  type        = string
}

variable "vm_name" {
  description = "VM name."
  type        = string
}

variable "nic_id" {
  description = "Network interface resource ID."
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

variable "vm_size" {
  description = "Virtual machine size."
  type        = string
}

variable "vm_image_publisher" {
  description = "VM image publisher."
  type        = string
}

variable "vm_image_offer" {
  description = "VM image offer."
  type        = string
}

variable "vm_image_sku" {
  description = "VM image SKU."
  type        = string
}

variable "vm_image_version" {
  description = "VM image version."
  type        = string
}

