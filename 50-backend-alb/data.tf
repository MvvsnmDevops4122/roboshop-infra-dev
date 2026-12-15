

# Retrieve backend_alb Security Group ID from SSM Parameter Store.
data "aws_ssm_parameter" "backend_alb_sg_id" {
  name = "/${var.project}/${var.environment}/backend_alb_sg_id"
}

# Retrieve private subnet IDs from SSM Parameter Store.
data "aws_ssm_parameter" "private_subnet_ids" {
  name = "/${var.project}/${var.environment}/database_subnet_ids"
}

