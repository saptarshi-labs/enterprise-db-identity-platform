variable "subscription_id" {
  type        = string
  description = "Azure subscription ID"
}

variable "location" {
  type        = string
  default     = "centralindia"
  description = "Azure region for the project"
}

variable "prefix" {
  type        = string
  default     = "edip"
  description = "Prefix for each resource name"
}

variable "admin_source_ip" {
  type        = string
  description = "Public IP address"
}

variable "admin_user_name" {
  type        = string
  default     = "lxadmin"
  description = "Linux admin user for the VM"
}

variable "ssh_public_key_path" {
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
  description = "SSH public key path"
}

variable "vnet_ip_range" {
  type        = string
  default     = "10.10.0.0/16"
  description = "IP range of the project"
}

variable "control_vm_subnet_prefix" {
  type        = string
  default     = "10.10.1.0/24"
  description = "Control VM IP range"
}

variable "control_vm_size" {
  type        = string
  default     = "Standard_B2s_v2"
  description = "Control VM size"
}

variable "control_vm_disk" {
  type        = number
  default     = 64
  description = "Control VM disk size in GB"
}

variable "auto_shutdown_time" {
  type        = string
  default     = "2200"
  description = "Daily auto shutdown time in IST"
}

variable "tags" {
  type        = map(string)
  description = "Tags appiled to each resource"
  default = {
    project = "enterprise-db-identity-platform"
    owner   = "saptarshi"
    env     = "lab"
  }
}
