# Platform Engineering Core

Multi-environment AWS infrastructure platform built with Terraform. Provisions isolated networks, IAM controls, and centralized logging across Dev, Staging, and Production from a single codebase.

## Architecture

![Architecture](architecture.png)

## Overview

Most teams manage Dev, Staging, and Prod as separate AWS accounts. This project simulates that pattern in a single account using isolated VPCs with non-overlapping CIDR blocks, per-environment IAM roles, and a shared logging layer — all provisioned with reusable Terraform modules.

## Infrastructure

- 3 VPCs — Dev, Staging, Prod with isolated CIDR ranges
- 6 Subnets — public and private per environment
- 3 Internet Gateways — one per VPC
- 3 Route Tables — public routing per environment
- 3 IAM Roles with least-privilege policies
- 3 IAM Instance Profiles
- 1 S3 bucket — encrypted, versioned, public access blocked
- 3 CloudWatch Log Groups — 30 day retention
- 35 total resources deployed with a single command

## Security

- Least-privilege IAM roles scoped per environment
- S3 bucket encrypted with AES256
- All public S3 access blocked
- Versioning enabled on log bucket
- Network isolation via separate VPCs and CIDR ranges

## Stack

- Terraform 1.13
- AWS — VPC, IAM, S3, CloudWatch
- GitHub

## Structure

```
├── modules/
│   ├── vpc/         VPC, subnets, IGW, route tables
│   ├── iam/         roles, policies, instance profiles
│   └── logging/     S3 bucket, CloudWatch log groups
├── main.tf
├── variables.tf
├── outputs.tf
└── providers.tf
```

## Usage

```bash
terraform init
terraform plan
terraform apply
terraform destroy
```

## Outputs

```
dev_vpc_id         = vpc-0a50914e9ea87df61
staging_vpc_id     = vpc-00273394454f847e9
prod_vpc_id        = vpc-0ef3a2a18c1dceead
central_log_bucket = landing-zone-central-logs-1b85a433
```
Uday Kiran Jalli — 
GitHub = (https://github.com/UdayKiran-J23) 
LinkedIn = (https://www.linkedin.com/in/uday-jalli/)