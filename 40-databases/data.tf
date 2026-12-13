
# Retrieve the latest Amazon Machine Image (AMI) matching the specified owner and filters.
data "aws_ami" "ami" {
  most_recent = true
  owners      = ["973714476881"]

  # Filter AMI by name.
  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }

  # Select HVM virtualization type.
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Retrieve MongoDB Security Group ID from SSM Parameter Store.
data "aws_ssm_parameter" "mongodb_sg_id" {
  name = "/${var.project}/${var.environment}/mongodb_sg_id"
}

# Retrieve Redis Security Group ID from SSM Parameter Store.
data "aws_ssm_parameter" "redis_sg_id" {
  name = "/${var.project}/${var.environment}/redis_sg_id"
}

# Retrieve MySQL Security Group ID from SSM Parameter Store.
data "aws_ssm_parameter" "mysql_sg_id" {
  name = "/${var.project}/${var.environment}/mysql_sg_id"
}

# Retrieve RabbitMQ Security Group ID from SSM Parameter Store.
data "aws_ssm_parameter" "rabbitmq_sg_id" {
  name = "/${var.project}/${var.environment}/rabbitmq_sg_id"
}

# Retrieve database subnet IDs from SSM Parameter Store.
data "aws_ssm_parameter" "database_subnet_ids" {
  name = "/${var.project}/${var.environment}/database_subnet_ids"
}

# Retrieve the AWS account ID of the currently configured identity.
data "aws_caller_identity" "current" {}
