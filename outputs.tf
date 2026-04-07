output "vpc_id" {
  value = module.vpc.vpc_id
}

output "web_public_ip" {
  value = module.compute.web_instance_public_ip
}

output "database_endpoint" {
  value = module.database.db_endpoint
}
