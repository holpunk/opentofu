# Learning OpenTofu: 3-Tier Architecture Guide

Welcome to this comprehensive guide on learning **OpenTofu**! OpenTofu is an open-source version of Terraform, used for Infrastructure as Code (IaC). In this project, we will build a real-time **3-Tier Architecture** on AWS.

## What is OpenTofu?
OpenTofu allows you to define your infrastructure using a declarative language called HCL (HashiCorp Configuration Language). It manages the lifecycle of your resources: creation, updates, and destruction.

## The 3-Tier Architecture
A 3-tier architecture is a software architecture pattern where the application is organized into three logical and physical computing tiers:

1.  **Web Tier (Presentation)**: The entry point for users (Load Balancers/Web Servers).
2.  **Application Tier (Logic)**: Where the core business logic resides (Application Servers).
3.  **Database Tier (Data)**: Where the data is stored (Managed Databases).

---

## Project Structure
We use **Modules** to keep our code clean and reusable.
- `modules/vpc`: Handles networking (VPC, Subnets, IGW, NAT).
- `modules/security`: Manages Security Groups (Firewalls).
- `modules/compute`: Deploys EC2 instances for Web and App tiers.
- `modules/database`: provisions an RDS instance for the Database tier.

## How to use this project
1.  **Initialize**: `tofu init`
2.  **Plan**: `tofu plan`
3.  **Apply**: `tofu apply`

## Governance & Compliance Lifecycle
Governance in this project happens in a **three-stage lifecycle**:

### Stage 1: Pre-Apply (Policy as Code)
Before any resources are created, we analyze the **Plan Output**.
-   **Tool**: `Checkov` (or OPA).
-   **Operation**: `tofu plan -out=tfplan` -> `tofu show -json tfplan` -> `checkov -f tfplan.json`.
-   **Check**: This catches security holes (e.g., publicly open S3 buckets or unencrypted databases) **before** they even exist in AWS.
-   **Try it**: Run `./run-governance.sh` to see the automated workflow.

### Stage 2: During Apply (Resource Constraints)
OpenTofu validates variable types and constraints.
-   **Operation**: `variable "vpc_cidr" { validation { ... } }`.
-   **Check**: Prevents bad data (e.g., typos in CIDRs) from reaching the AWS API.

### Stage 3: Post-Apply (State Verification)
Verifies that the "Active" infrastructure maintains its integrity.
-   **Tool**: OpenTofu `check` blocks in `checks.tf`.
-   **Check**: Ensures that human error or manual AWS console changes haven't broken our governance rules.

Each folder contains a `README.md` with specific details about that module.
