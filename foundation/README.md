# Foundation: Terraform

Azure infrastructure for the enterprise-db-identity-platform lab.

**Status:** Stage 1.3, control VM.
Later stages add the Windows AD VM, 3 DB nodes and the app server here.

## What it creates

| Resource | Azure name | Purpose |
|---|---|---|
| Resource group | `edip-rg-lab` | Holds every lab resource |
| Virtual network | `edip-vnet-lab` (10.10.0.0/16) | Private network for the whole lab |
| Subnet | `edip-snet-mgmt` (10.10.1.0/24) | Management subnet (control VM) |
| Network security group | `edip-nsg-mgmt` | Allows SSH only from the admin's public IP |
| Public IP | `edip-pip-control-vm` | Static IP for SSH access |
| Network interface | `edip-nic-control-vm` | Control VM network card |
| Virtual machine | `edip-vm-control` | Rocky Linux 9, Standard_B2s_v2, SSH key login only |
| Shutdown schedule | (attached to the VM) | Stops the VM daily at 22:00 IST |

The control VM runs Ansible, Docker builds and SSH access to the other lab VMs.
In Stages 1 to 2 it also hosts single dev instances of MongoDB, PostgreSQL and Neo4j.

## Files

| File | Contents |
|---|---|
| `versions.tf` | Terraform and provider version requirements |
| `providers.tf` | Azure provider configuration |
| `variables.tf` | Input variables and defaults |
| `terraform.tfvars.example` | Template for your own values |
| `network.tf` | Resource group, VNet, subnet |
| `security.tf` | NSG, SSH rule, subnet association |
| `vm-control.tf` | Public IP, NIC, control VM, auto-shutdown |
| `outputs.tf` | IPs and SSH command |

## Prerequisites

- Terraform 1.15 or later and Azure CLI
- Logged in: `az login`
- Resource providers registered (once per subscription):
  ```
  az provider register --namespace Microsoft.Compute
  az provider register --namespace Microsoft.Network
  az provider register --namespace Microsoft.DevTestLab
  ```
- Rocky Linux image terms accepted (once per subscription):
  ```
  az vm image terms accept --urn resf:rockylinux-x86_64:9-base:latest
  ```
- An SSH key pair at `~/.ssh/id_ed25519` (`ssh-keygen -t ed25519`)
- Quota in Central India: Standard Bsv2 family vCPUs of at least 2

AzureRM 5.x does not register resource providers automatically. This subscription already had Microsoft.Compute, Microsoft.Network and Microsoft.DevTestLab registered (checked on 2 Dec 2026)
## Setup

1. Copy the template and fill in your values:
   ```
   Copy-Item terraform.tfvars.example terraform.tfvars
   ```
   - `subscription_id`: `az account show --query id --output tsv`
   - `admin_source_ip`: `Invoke-RestMethod https://api.ipify.org`
2. Run:
   ```
   terraform init
   terraform fmt
   terraform validate
   terraform plan -out=tfplan
   terraform apply tfplan
   ```
3. Connect:
   ```
   terraform output -raw ssh_command
   ```

## Day-to-day

- **Start the VM** after auto-shutdown:
  `az vm start --resource-group edip-rg-lab --name edip-vm-control`
- **Stop the VM** when done (stops compute billing):
  `az vm deallocate --resource-group edip-rg-lab --name edip-vm-control`
- **Your public IP changed** (SSH times out): update `admin_source_ip` in
  `terraform.tfvars`, then `terraform apply`. Only the NSG rule changes.

## Tear down

```
terraform destroy
```
Removes everything in this folder, including the VM and its disk.

## Security notes

- `terraform.tfvars`, `*.tfstate` and private keys are git-ignored. Never commit them.
- Password login is disabled on the VM; access is by SSH key only.
- SSH is open only to a single `/32` source IP.