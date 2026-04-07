# Compute Layer

This module manages the execution environment for both the Presentation (Web) and Logic (Application) tiers.

## Components
- **Web EC2 Instance**: Deployed in a public subnet with a public IP. This is where your web server (Nginx/Apache) would run.
- **Application EC2 Instance**: Deployed in a private subnet. This is where your business logic (Node.js, Python, Java) would run.

## Dynamic Scaling Note
In this example, we use single EC2 instances for clarity. In a production environment, these would be replaced by **AWS Auto Scaling Groups** and **Elastic Load Balancers** for high availability.

## Inputs
- `web_subnet_ids`: Subnets for the public tier.
- `app_subnet_ids`: Subnets for the private tier.
- `web_sg_id`: Security group allowing HTTP access.
- `app_sg_id`: Security group allowing access from the Web tier.
