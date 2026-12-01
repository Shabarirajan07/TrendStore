# TrendStore - Terraform Infrastructure

## Overview

This directory contains the Terraform configuration used to provision AWS infrastructure for the TrendStore DevOps project.

Terraform manages the networking infrastructure, Amazon EKS cluster, worker nodes, IAM roles and Jenkins EC2 instance.

## AWS Configuration

| Configuration | Value |
|---|---|
| AWS Region | ap-south-1 |
| Project | TrendStore |
| Environment | dev |
| VPC CIDR | 10.0.0.0/16 |
| EKS Cluster | trendstore-eks |
| Worker Instance Type | t3.medium |
| Desired Worker Nodes | 2 |
| Jenkins Instance Type | t3.medium |

## Directory Structure

```text
terraform/
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
└── .terraform.lock.hcl
```

## Infrastructure Components

- Amazon VPC
- Public and private subnets
- Internet Gateway
- Public and private route tables
- IAM roles and policies
- Amazon EKS cluster
- EKS managed node group
- Jenkins EC2 instance
- Jenkins security group
- EKS access configuration
- Worker node launch template

## Terraform Files

| File | Purpose |
|---|---|
| main.tf | AWS infrastructure resources |
| providers.tf | AWS provider configuration |
| variables.tf | Configurable infrastructure variables |
| outputs.tf | Infrastructure output values |
| .terraform.lock.hcl | Provider dependency versions |

## Prerequisites

- Terraform 1.5 or later
- AWS CLI
- AWS account with appropriate IAM permissions
- Configured AWS credentials or IAM role
- Existing EC2 key pair for Jenkins

## Terraform Commands

Initialize Terraform:

```bash
terraform init
```

Format configuration:

```bash
terraform fmt
```

Validate configuration:

```bash
terraform validate
```

Review infrastructure changes:

```bash
terraform plan
```

Apply infrastructure changes only when intentionally deploying or updating infrastructure:

```bash
terraform apply
```

## Security and State Management

- Terraform state files must not be committed to GitHub.
- Terraform plan files must remain excluded from version control.
- Sensitive variable files must not be committed.
- AWS access should use IAM roles or securely configured credentials.
- Private SSH keys must remain outside the repository.
- The Terraform provider lock file should be committed.

## Important

Run Terraform commands from this directory.

Do not run `terraform apply` or `terraform destroy` during documentation or repository cleanup.

Preserve the existing infrastructure state when maintaining the deployed TrendStore environment.
