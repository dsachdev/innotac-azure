# Azure Free-Tier-Friendly IaC Foundation

This workspace provides two equivalent Infrastructure as Code stacks for Azure:

- `bicep/`: Azure-native Bicep implementation
- `terraform/`: Terraform implementation using the AzureRM provider

Both stacks deploy the same baseline environment:

- One resource group
- One virtual network and subnet
- One network security group with SSH restricted to a single admin CIDR
- One public IP and network interface
- One Linux virtual machine sized for free-account-friendly usage
- One Azure SQL logical server
- One Azure SQL Database configured as General Purpose serverless with cost-conscious defaults
- Optional SQL firewall rules for approved client IPs only

## Important Free-Tier Notes

- The Linux VM configuration defaults to `Standard_B1s`, a commonly free-account-friendly SKU, but Azure free-account eligibility, SKU availability, and regional availability vary by subscription and date.
- Azure SQL Database's current free offer is represented here with a free-offer-friendly General Purpose serverless configuration. The actual "free offer" application may still depend on Azure-side offer availability and, in some subscriptions, may require selecting the free offer in the Azure portal.
- Public IPs, storage growth, diagnostic add-ons, unsupported regions, or choosing a different VM size can create charges.
- This repo intentionally avoids premium networking, managed disks beyond the minimum, monitoring add-ons, and broad firewall rules.

## Shared Inputs

Both stacks align on these main inputs:

- `location`
- `resource_prefix`
- `admin_source_cidr`
- `vm_admin_username`
- `vm_ssh_public_key`
- `sql_admin_username`
- `sql_admin_password`
- `sql_firewall_rules`

## Prerequisites

### Bicep

- Azure CLI installed and logged in
- Bicep support enabled in Azure CLI
- Subscription-level deployment permissions to create a resource group

### Terraform

- Terraform installed
- Azure CLI installed and logged in, or equivalent AzureRM auth environment variables

## Deploy

### Bicep

1. Copy `bicep/main.parameters.example.json` to a local parameters file and fill in your values.
2. Create the deployment:

```bash
az deployment sub create \
  --location eastus \
  --name free-tier-foundation \
  --template-file bicep/main.bicep \
  --parameters @bicep/main.parameters.json
```

3. Preview changes before deploying:

```bash
az deployment sub what-if \
  --location eastus \
  --name free-tier-foundation-preview \
  --template-file bicep/main.bicep \
  --parameters @bicep/main.parameters.json
```

### Terraform

1. Copy `terraform/terraform.tfvars.example` to `terraform/terraform.tfvars` and fill in your values.
2. Initialize the working directory:

```bash
cd terraform
terraform init
```

3. Review the plan:

```bash
terraform plan
```

4. Apply the plan:

```bash
terraform apply
```

## Destroy

### Bicep

Delete the resource group created by the deployment:

```bash
az group delete --name rg-yourprefix-eastus --yes --no-wait
```

### Terraform

```bash
cd terraform
terraform destroy
```

## Validation

### Bicep

```bash
az bicep build --file bicep/main.bicep
az deployment sub what-if \
  --location eastus \
  --name free-tier-foundation-preview \
  --template-file bicep/main.bicep \
  --parameters @bicep/main.parameters.json
```

### Terraform

```bash
cd terraform
terraform fmt -recursive
terraform validate
terraform plan
```

## Security Defaults

- SSH is limited to `admin_source_cidr`
- Only port `22` is opened inbound by default
- SQL server public access is enabled only so explicitly approved client IPs can connect
- SQL firewall rules are empty by default, so no client IP is granted until you provide one
- Secrets are always supplied as inputs and never hardcoded

## Known Limitations

- The SQL free offer itself is an Azure commercial offer, not a separate ARM/Terraform resource type. These templates create a serverless database shape intended to align with the offer, but they cannot force Azure to attach a subscription-level promotion if Azure does not expose it automatically.
- This first version uses SQL authentication only.
- The VM is intentionally simple and public-IP-based for first access; a private-only topology would be safer but more complex and more likely to add cost or operator friction.

#innotac-azure
