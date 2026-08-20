output "vm_public_ip" {
  description = "Public IP of the runner VM (SSH: azadmin@<ip>)."
  value       = azurerm_public_ip.this.ip_address
}

output "agent_pool_name" {
  description = "Azure DevOps agent pool name to target from pipelines."
  value       = azuredevops_agent_pool.this.name
}

output "agent_names" {
  description = "Agent names that will register into the pool once the VM boots."
  value       = [for i in range(var.agent_count) : format("agent-%02d", i + 1)]
}