locals {
  ami_id = data.aws_ami.ami.id

  # AWS parameter store public subnet ID's as comma-separated string.
  # split the comma-separated public subnet IDs into a list and use the first one
  public_subnet_ids = split(",", data.aws_ssm_parameter.public_subnet_ids.value)[0] # Use the first public subnet ID from the list
  bastion_sg_id = data.aws_ssm_parameter.bastion_sg_id.value
  common_tags = {
    Project     = var.project
    Environment = var.environment
    Name = "${var.project}-${var.environment}-bastion" # roboshop-dev
  }

}