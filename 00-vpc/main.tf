# MODULE
# A Terraform module is a collection of Terraform configuration files.
# It helps us reuse the same infrastructure code across multiple environments.

module "vpc" {
  #source = "../../terraform-aws-vpc" # Path to the VPC module

  source = "git::https://github.com/MvvsnmDevops4122/terraform-aws-vpc.git?ref=main" # Path to the VPC module

# Reinitialize Terraform with the current backend configuration
# terraform init -reconfigure


  # Input values passed from the root module to the child module
  project     = var.project
  environment = var.environment
}

