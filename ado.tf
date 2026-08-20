data "azuredevops_project" "this" {
  name = var.project_name
}

resource "azuredevops_agent_pool" "this" {
  name           = var.pool_name
  pool_type      = "automation"
  auto_provision = false
  auto_update    = true
}

resource "azuredevops_agent_queue" "this" {
  project_id    = data.azuredevops_project.this.id
  agent_pool_id = azuredevops_agent_pool.this.id
}

resource "azuredevops_pipeline_authorization" "this" {
  project_id  = data.azuredevops_project.this.id
  resource_id = azuredevops_agent_queue.this.id
  type        = "queue"
}