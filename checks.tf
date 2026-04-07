# OpenTofu Governance Checks
# These blocks run after 'tofu apply' and verify that the infrastructure 
# meets our internal compliance standards.

check "vpc_compliance" {
  data "aws_vpc" "current" {
    id = module.vpc.vpc_id
  }

  assert {
    condition     = data.aws_vpc.current.enable_dns_hostnames == true
    error_message = "Governance Violation: VPC must have DNS hostnames enabled for internal service discovery."
  }
}

check "tagging_compliance" {
  data "aws_instance" "web_check" {
    instance_id = module.compute.web_instance_id # I'll need to export this ID
  }

  assert {
    condition     = contains(keys(data.aws_instance.web_check.tags), "Project")
    error_message = "Governance Violation: Required tag 'Project' is missing from the Web instance."
  }
}

check "database_storage_compliance" {
  data "aws_db_instance" "current" {
    db_instance_identifier = var.project_name != null ? "${var.project_name}-database" : "opentofu-3tier-database"
  }

  assert {
    condition     = data.aws_db_instance.current.allocated_storage >= 20
    error_message = "Governance Violation: Database storage must be at least 20GB for production compliance."
  }
}
