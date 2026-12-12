# Retrieve the most recent Amazon Machine Image (AMI) ID for the specified owner and filters.
data "aws_ami" "ami" {
  most_recent      = true
  owners           = ["973714476881"]

  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Retive public subnet IDs from AWS Systems Manager Parameter Store (SSM) based on the project and environment variables.
data "aws_ssm_parameter" "public_subnet_ids" {
  name = "/${var.project}/${var.environment}/public_subnet_ids"
}

# Retrive bastion security group ID from AWS Systems Manager Parameter Store (SSM) based on the project and environment variables.
data "aws_ssm_parameter" "bastion_sg_id" {
  name = "/${var.project}/${var.environment}/bastion_sg_id" # Replace with your SSM parameter path/name
}