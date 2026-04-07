# Security Architecture

The security module implements the core principle of **Least Privilege**.

## Security Flow
- **Web SG**: Accessible from the internet (port 80).
- **App SG**: Accessible *only* from the Web SG (port 8080).
- **Database SG**: Accessible *only* from the App SG (port 5432).

This ensures that the database layer is never directly exposed, even if a user manages to gain access to the application tier.

## Inputs
- `vpc_id`: Required to attach the security groups.
- `project_name`: Used for naming security groups.

## Outputs
- `web_sg_id`, `app_sg_id`, `db_sg_id`: Security group IDs to be attached to compute resources.
