# Networking Module (VPC)

This module handles the foundational networking layer for the 3-tier architecture.

## Resources Created
- **VPC**: A logically isolated virtual network.
- **Public Subnets**: Hosting the Web tier (Internet accessible).
- **Private Subnets (App)**: Hosting the Application tier (Business logic).
- **Private Subnets (DB)**: Hosting the Database tier (Storage).
- **Internet Gateway (IGW)**: Allows communication between the VPC and the internet.
- **Route Tables**: Controls traffic flow within the VPC.

## Inputs
| Name | Description | Type |
|------|-------------|------|
| vpc_cidr | CIDR block for the VPC | string |
| project_name | Project name for tagging | string |
| public_subnets | List of public subnets CIDRs | list(string) |
| private_app_subnets | List of app subnets CIDRs | list(string) |
| private_db_subnets | List of db subnets CIDRs | list(string) |

## Outputs
| Name | Description |
|------|-------------|
| vpc_id | The ID of the VPC |
| public_subnet_ids | List of IDs of public subnets |
| private_app_subnet_ids | List of IDs of private app subnets |
| private_db_subnet_ids | List of IDs of private db subnets |

## Governance Features
- **Validation**: The `vpc_cidr` is validated to ensure it follows standard networking formats.
- **Tagging**: Inherits default tags from the provider and adds a local `Name` tag for visibility.
- **Traffic Routing**: Enforces strict routing between tiers (Internet Gateway is only attached to the Public Subnet).
