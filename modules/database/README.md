# Database Tier (Data Layer)

This module provisions a managed Amazon RDS instance.

## Why RDS?
Using a managed service like RDS for the 3rd tier is a best practice because:
- **Management**: AWS handles patches, backups, and scaling.
- **Security**: Placed in private subnets, only accessible by the application tier.
- **Reliability**: Easy to enable Multi-AZ for high availability.

## Inputs
- `db_subnet_ids`: Private subnets where the DB will live.
- `db_sg_id`: Security group ID (restricted to App tier access).
- `db_password`: Sensitive variable for DB authentication.

## Security Warning
Never hardcode passwords in `.tf` files. Use environment variables or a `terraform.tfvars` file (which should be in `.gitignore`).
