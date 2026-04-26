variable "location" {
  description = "Azure region for the SQL resources."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name."
  type        = string
}

variable "sql_server_name" {
  description = "SQL logical server name."
  type        = string
}

variable "sql_database_name" {
  description = "SQL database name."
  type        = string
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

