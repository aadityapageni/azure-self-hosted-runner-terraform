variable "resource_prefix" {
  description = "Prefix applied to all Azure resource names."
  type        = string
  default     = "srh"
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
  default     = "rg-self-hosted-runner"
}

variable "location" {
  description = "Azure region to deploy into."
  type        = string
  default     = "eastus"
}

variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default = {
    environment = "lab"
    owner       = "platform"
  }
}

variable "vnet_address_space" {
  description = "Address space for the virtual network."
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_address_prefix" {
  description = "Address prefix for the agent subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "admin_username" {
  description = "Local admin user on the VM."
  type        = string
  default     = "azadmin"
}

variable "ssh_public_key" {
  description = "SSH public key used to authenticate to the VM."
  type        = string
  sensitive   = true
}

variable "admin_source_ip" {
  description = "CIDR allowed to SSH to the VM. Default 0.0.0.0/0 (anywhere); auth is key-only (password disabled)."
  type        = string
  default     = "0.0.0.0/0"
}

variable "vm_size" {
  description = "Azure VM size for the runner host."
  type        = string
  default     = "Standard_F4s_v2"
}

variable "agent_count" {
  description = "Number of parallel Azure DevOps agents to install on the VM."
  type        = number
  default     = 5
}

variable "pool_name" {
  description = "Azure DevOps agent pool name."
  type        = string
  default     = "self-hosted-linux"
}

variable "project_name" {
  description = "Azure DevOps project the pool should be queued to."
  type        = string
  default     = "heapp-force-push-lab-student42"
}

variable "ado_org_service_url" {
  description = "Azure DevOps organization URL (e.g. https://dev.azure.com/<org>/)."
  type        = string
  sensitive   = true
}

variable "ado_personal_access_token" {
  description = "PAT with Agent Pools (Read/Manage) scope; used by provider and agent registration."
  type        = string
  sensitive   = true
}