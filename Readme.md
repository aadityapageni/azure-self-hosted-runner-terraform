# Self-hosted Azure DevOps Runner

Deploys a single Azure VM (`Standard_F4s_v2`, Ubuntu 24.04) running **5 parallel Azure DevOps self-hosted agents** as systemd services, registered into an agent pool for the `heapp-force-push-lab-student42` project.

## Architecture

- VM `srh-vm` — Ubuntu 24.04, 4 vCPU / 8 GiB
- 5 agents (`agent-01`..`agent-05`) under `/opt/azagent/a1..a5`, each its own systemd service
- Agents poll Azure DevOps 24/7; each runs one job at a time → 5 parallel jobs
- Agents only need outbound HTTPS to `dev.azure.com` + `*.blob.core.windows.net`
- SSH (port 22) open from anywhere, **key-only auth** (`disable_password_authentication = true`); use `azadmin@<public-ip>`

## Usage

1. Fill in `terraform.tfvars` (SSH public key, admin source IP).
2. Authenticate to Azure (`az login` or `ARM_*` env vars).
3. `terraform init`
4. `terraform plan`
5. `terraform apply`

Pipelines target the pool:

```yaml
pool:
  name: self-hosted-linux
strategy:
  maxParallel: 5
```

## Prerequisites / Gotchas

- **Parallel jobs:** the org needs **5 self-hosted parallel jobs**. Free tier provides 1; buy 4 more at $15/mo each under Org settings → Billing.
- **PAT scope:** `Agent Pools (Read, Manage)` at organization level. The PAT is embedded in the VM `custom_data` at deploy time.
- **Rotate the PAT:** the original PAT was exposed (pasted in chat / committed). Regenerate it in Azure DevOps and update `terraform.tfvars`.
- Each agent shares the VM's CPU/RAM/Docker daemon — jobs are not isolated from each other.

```diff
+ This line will turn green
- This line will turn red
! This line will turn orange
```
