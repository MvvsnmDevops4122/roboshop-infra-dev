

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
# Retrieve catalogue Security Group ID from SSM Parameter Store.

data "aws_ssm_parameter" "catalogue_sg_id" {
  name = "/${var.project}/${var.environment}/catalogue_sg_id"
}

# Retrieve private subnet IDs from SSM Parameter Store.

data "aws_ssm_parameter" "private_subnet_ids" {
  name = "/${var.project}/${var.environment}/private_subnet_ids"
}

data "aws_ssm_parameter" "vpc_id" {
  name = "/${var.project}/${var.environment}/vpc_id"
}

data "aws_ssm_parameter" "backend_alb_listener_arn" {
  name = "/${var.project}/${var.environment}/backend_alb_listener_arn"
}