# Azure Networking with Terraform

## Overview

A hands-on cloud networking project demonstrating Azure infrastructure
deployment, network connectivity, routing and security using Terraform.

This project simulates separate production and development environments
within a fictional enterprise.

## Architecture

```mermaid
flowchart LR
    subgraph PROD["Production VNet - 10.10.0.0/16"]
        subgraph PS["Subnet - 10.10.1.0/24"]
            NSG["Network Security Group"]
            P["vm-prod"]
        end
    end

    subgraph DEV["Development VNet - 10.20.0.0/16"]
        subgraph DS["Subnet - 10.20.1.0/24"]
            D["vm-dev"]
        end
    end

    PROD <-->|VNet Peering| DEV
    NSG -.- PS
```

## Technologies

- Microsoft Azure
- Terraform and AzureRM provider
- Azure CLI
- Bash
- Linux virtual machines

## Infrastructure

| Component | Configuration |
|-----------|---------------|
| Region | West US 2 |
| Production VNet | 10.10.0.0/16 |
| Production subnet | 10.10.1.0/24 |
| Development VNet | 10.20.0.0/16 |
| Development subnet | 10.20.1.0/24 |
| Connectivity | Bidirectional VNet peering |
| Security | Production subnet NSG |
| Virtual machines | Ubuntu Linux ARM64 |

## Prerequisites

- Terraform installed
- Azure CLI installed
- An Azure subscription with deployment permissions
- An RSA SSH public key at ~/.ssh/id_rsa.pub
- Available regional quota for the configured VM size

## Deployment

Authenticate and select your intended Azure subscription.

```bash
az login
export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)

terraform init
terraform fmt
terraform validate
terraform plan -out=lab01.tfplan
terraform show lab01.tfplan
terraform apply lab01.tfplan
terraform state list
```

Review the execution plan before applying it.
Deploying Azure infrastructure may incur charges.

## Connectivity Test Results

| Test | Before NSG | After NSG |
|------|------------|-----------|
| Production to Development | Allowed | Allowed |
| Development to Production | Allowed | Blocked |

The NSG denies new inbound ICMP traffic initiated from the development
subnet toward the production subnet.

Production-initiated ICMP traffic remains permitted because Azure NSGs
are stateful.

## Skills Demonstrated

- Infrastructure as Code
- Terraform resource dependencies
- Azure VNet peering
- Effective route table analysis
- Stateful network traffic filtering
- Connectivity troubleshooting
- Azure resource lifecycle management

## Cleanup

```bash
terraform plan -destroy -out=destroy.tfplan
terraform show destroy.tfplan
terraform apply destroy.tfplan
terraform state list
```

All 13 Terraform-managed resources were successfully destroyed
after completing the lab.

## Security

Terraform state files, saved plans, credentials and private keys
are excluded from version control.

This project is a personal educational lab, not a production deployment.