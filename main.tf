module "vpc" {
  source       = "./modules/vpc"
  vpc_cidr     = var.vpc_cidr
  project_name = var.project_name
}

module "security" {
  source       = "./modules/security"
  vpc_id       = module.vpc.vpc_id
  project_name = var.project_name
}

module "compute" {
  source         = "./modules/compute"
  project_name   = var.project_name
  web_subnet_ids = module.vpc.public_subnet_ids
  app_subnet_ids = module.vpc.private_app_subnet_ids
  web_sg_id      = module.security.web_sg_id
  app_sg_id      = module.security.app_sg_id
}

module "database" {
  source        = "./modules/database"
  project_name  = var.project_name
  db_subnet_ids = module.vpc.private_db_subnet_ids
  db_sg_id      = module.security.db_sg_id
  db_password   = var.db_password
}
