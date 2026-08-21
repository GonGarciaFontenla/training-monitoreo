module "networking" {
  source = "./modules/networking"

  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
}

module "ec2" {
  source = "./modules/ec2"

  instance_type     = var.instance_type
  subnet_id         = module.networking.public_subnet_ids[0]
  security_group_id = module.networking.ec2_security_group_id
  public_key        = var.public_key
}

module "alb" {
  source = "./modules/alb"

  vpc_id             = module.networking.vpc_id
  public_subnet_ids  = module.networking.public_subnet_ids
  security_group_id  = module.networking.alb_security_group_id
  target_instance_id = module.ec2.instance_id
}

module "rds" {
  source = "./modules/rds"

  instance_class    = var.db_instance_class
  db_name           = var.db_name
  username          = var.db_username
  password          = var.db_password
  subnet_ids        = concat(module.networking.public_subnet_ids, module.networking.private_subnet_ids)
  security_group_id = module.networking.rds_security_group_id
}

module "lambda" {
  source = "./modules/lambda"
}


module "cloudwatch_sns" {
  source = "./modules/cloudwatch/sns"

  alert_email = var.alert_email
  tags        = var.tags
}

module "cloudwatch_alarms" {
  source = "./modules/cloudwatch/alarms"

  sns_topic_arn        = module.cloudwatch_sns.topic_arn
  ec2_instance_id      = module.ec2.instance_id
  alb_arn              = module.alb.alb_arn
  lambda_function_name = module.lambda.lambda_function_name
  rds_instance_id      = module.rds.db_instance_id
  tags                 = var.tags
}

module "cloudwatch_dashboard" {
  source = "./modules/cloudwatch/dashboard"

  aws_region           = var.aws_region
  ec2_instance_id      = module.ec2.instance_id
  alb_arn              = module.alb.alb_arn
  lambda_function_name = module.lambda.lambda_function_name
  rds_instance_id      = module.rds.db_instance_id
  alarm_arns           = module.cloudwatch_alarms.alarm_arns
  tags                 = var.tags
}
