locals {
  # Get the AMI ID
  ami_id = data.aws_ami.ami.id

  # Get the first database subnet ID from the SSM parameter
  database_subnet_ids = split(",", data.aws_ssm_parameter.database_subnet_ids.value)[0]

  # Get Security Group IDs from SSM Parameter Store
  mongodb_sg_id  = data.aws_ssm_parameter.mongodb_sg_id.value
  redis_sg_id    = data.aws_ssm_parameter.redis_sg_id.value
  mysql_sg_id    = data.aws_ssm_parameter.mysql_sg_id.value
  rabbitmq_sg_id = data.aws_ssm_parameter.rabbitmq_sg_id.value

  # Common tags for all resources
  common_tags = {
    Project     = var.project
    Environment = var.environment
    Name        = "${var.project}-${var.environment}-mongodb"
  }

  # Get the current AWS account ID
  account_id = data.aws_caller_identity.current.account_id
}