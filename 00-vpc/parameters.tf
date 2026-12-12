
# --------------------------------------------------
# VPC ID
# --------------------------------------------------
# Stores the VPC ID in AWS SSM Parameter Store.
# Other modules can retrieve this value whenever required.

resource "aws_ssm_parameter" "vpc_id" {
  # Parameter path: /project/environment/vpc_id
  name = "/${var.project}/${var.environment}/vpc_id"

  # String stores a single value.
  type = "String"

  # Gets the VPC ID from the VPC module output.
  value = module.vpc.vpc_id
}


# --------------------------------------------------
# PUBLIC SUBNET IDS
# --------------------------------------------------
# Stores all public subnet IDs in SSM Parameter Store.

resource "aws_ssm_parameter" "public_subnet_ids" {
  name = "/${var.project}/${var.environment}/public_subnet_ids"

  # StringList stores multiple comma-separated values.
  type = "StringList"

  # module.vpc.public_subnet_ids returns a list of subnet IDs.
  # join() converts the list into a comma-separated string.
  # SSM Parameter Store requires a string value, so convert the subnet ID list into comma-separated values.
  value = join(",", module.vpc.public_subnet_ids) # 
}


# --------------------------------------------------
# PRIVATE SUBNET IDS
# --------------------------------------------------
# Stores all private subnet IDs in SSM Parameter Store.

resource "aws_ssm_parameter" "private_subnet_ids" {
  name = "/${var.project}/${var.environment}/private_subnet_ids"

  type = "StringList"

  # Converts the private subnet ID list into a comma-separated string.
  value = join(",", module.vpc.private_subnet_ids)
}


# --------------------------------------------------
# DATABASE SUBNET IDS
# --------------------------------------------------
# Stores all database subnet IDs in SSM Parameter Store.

resource "aws_ssm_parameter" "database_subnet_ids" {
  name = "/${var.project}/${var.environment}/database_subnet_ids"

  type = "StringList"

  # Converts the database subnet ID list into a comma-separated string.
  value = join(",", module.vpc.database_subnet_ids)
}

