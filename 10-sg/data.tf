# This Terraform configuration file retrieves the VPC ID from AWS Systems Manager Parameter Store (SSM) based on the project and environment variables.
data "aws_ssm_parameter" "vpc_id" {
  name = "/${var.project}/${var.environment}/vpc_id" # Replace with your actual SSM parameter name
}
