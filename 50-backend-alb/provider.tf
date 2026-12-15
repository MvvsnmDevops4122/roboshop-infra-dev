
# Terraform configuration block
terraform {
  # Specifies the required providers
  required_providers {
    aws = {
      source  = "hashicorp/aws" # Provider source
      version = "6.70.0"       # Provider version
    }
  }

  # S3 backend configuration for remote state storage
  backend "s3" {
    bucket       = "bucket-remote-state-dev" # S3 bucket name
    key          = "backend-alb.tfstate"     # State file location in S3
    region       = "us-east-1"                     # S3 bucket region
    use_lockfile = true                            # Enables state locking
  }
}

# AWS provider configuration block
provider "aws" {
  region = "us-east-1" # AWS region where resources will be created
}
