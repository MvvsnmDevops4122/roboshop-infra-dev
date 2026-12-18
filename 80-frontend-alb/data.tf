

# Retrieve backend_alb Security Group ID from SSM Parameter Store.
data "aws_ssm_parameter" "frontend_alb_sg_id" {
  name = "/${var.project}/${var.environment}/frontend_alb_sg_id"
}

# Retrieve public subnet IDs from SSM Parameter Store.
data "aws_ssm_parameter" "public_subnet_ids" {
  name = "/${var.project}/${var.environment}/public_subnet_ids"
}

# Retrieve frontend_alb_certificate_arn subnet IDs from SSM Parameter Store.
data "aws_ssm_parameter" "frontend_alb_certificate_arn" {
  name = "/${var.project}/${var.environment}/frontend_alb_certificate_arn"
}
