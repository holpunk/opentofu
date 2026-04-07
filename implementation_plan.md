# Implementation Plan: 3-Tier Architecture with OpenTofu

This plan outlines the steps to build a production-ready 3-tier architecture (Web, Application, and Database layers) using OpenTofu on AWS.

## Architecture Overview
1.  **Networking Layer**: VPC, Public Subnets (Web), Private Subnets (App & DB), Internet Gateway, and NAT Gateway.
2.  **Web Layer**: Public-facing EC2 instances or an ALB.
3.  **Application Layer**: Private EC2 instances for business logic.
4.  **Database Layer**: Amazon RDS (PostgreSQL/MySQL) in private subnets.

## Project Structure
```text
.
├── main.tf                 # Root module calls
├── providers.tf            # Provider configuration
├── variables.tf            # Root variables
├── outputs.tf              # Root outputs
├── modules/
│   ├── vpc/                # Networking module
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── README.md
│   ├── security/           # Security groups module
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── README.md
│   ├── compute/            # Web & App instances
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── README.md
│   └── database/           # RDS instance
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       └── README.md
└── README.md               # Main documentation
```

## Phase 1: Foundation (Networking)
- Create VPC with public and private subnets across multiple AZs.
- Set up Routing tables and Gateways.

## Phase 2: Security
- Define Security Groups for each tier (Web allows 80/443, App allows only from Web, DB allows only from App).

## Phase 3: Compute
- Deploy EC2 instances (or Auto Scaling Groups) for the Web and App layers.

## Phase 4: Data Layer
- Provision a managed RDS instance in the private database subnets.

## Phase 5: Integration & Documentation
- Connect modules in the root `main.tf`.
- Generate READMEs for each module explaining inputs/outputs.
