module "vpc" {
  source        = "./modules/vpc"
  cidr_block    = var.cidr_block
  public_subnets = var.public_subnets
  private_subnets = var.private_subnets
  azs           = var.azs
}

module "alb" {
  source               = "./modules/alb"
  vpc_id               = module.vpc.vpc_id
  public_subnets       = module.vpc.public_subnets
  security_group_id    = var.alb_security_group_id
  target_port          = var.target_port
}

module "ecs" {
  source             = "./modules/ecs"
  cluster_name       = var.cluster_name
  app_family         = var.app_family
  cpu                = var.ecs_cpu
  memory             = var.ecs_memory
  execution_role_arn = var.execution_role_arn
  subnets            = module.vpc.private_subnets
  security_groups    = var.ecs_security_group_ids
  desired_count      = var.ecs_desired_count
  target_group_arn   = module.alb.target_group_arn
  container_name     = var.container_name
  container_port     = var.container_port
}

module "rds" {
  source               = "./modules/rds"
  instance_class       = var.rds_instance_class
  db_name              = var.rds_db_name
  db_user              = var.rds_db_user
  db_password          = var.rds_db_password
  security_group_id    = var.rds_security_group_id
  private_subnets      = module.vpc.private_subnets
}

module "s3" {
  source      = "./modules/s3"
  bucket_name = var.s3_bucket_name
}

module "iam" {
  source = "./modules/iam"
}

