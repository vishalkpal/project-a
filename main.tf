module "vpc" {
  source = "./vpc"
  project = var.project
  public_subnet_count = var.public_subnet_count
  private_subnet_count = var.private_subnet_count
}

module "alb" {
  source = "./alb"
  project = var.project
  vpc_id = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
}

module "ecs" {
  source = "./ecs"
  project = var.project
  vpc_id = module.vpc.vpc_id
  private_subnet_ids = module.vpc.private_subnet_ids
  alb_target_group_arn = module.alb.target_group_arn
}

module "rds" {
  source = "./rds"
  project = var.project
  vpc_id = module.vpc.vpc_id
  private_subnet_ids = module.vpc.private_subnet_ids
  db_username = local.db_secret.username
  db_password = local.db_secret.password
}

data "aws_secretsmanager_secret" "cloudzenia_db" {
  name = "cloudzenia_db"
}

data "aws_secretsmanager_secret_version" "cloudzenia_db" {
  secret_id = data.aws_secretsmanager_secret.cloudzenia_db.id
}

locals {
  db_secret = jsondecode(data.aws_secretsmanager_secret_version.cloudzenia_db.secret_string)
}
