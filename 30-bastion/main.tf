
# Create an AWS EC2 instance for the Bastion Host.
# - Use the latest AMI ID based on the specified owner and filters.
# - Get the public subnet ID and Bastion Security Group ID from AWS SSM Parameter Store.
# - Attach the IAM Instance Profile to provide the permissions defined in the IAM Role.
# - Configure the root EBS volume with the required size and volume type.

resource "aws_instance" "main" {
  ami           = local.ami_id
  instance_type = "t3.micro"

  # Configure network settings
  subnet_id              = local.public_subnet_ids
  vpc_security_group_ids = [local.bastion_sg_id]

  # Attach IAM Instance Profile
  iam_instance_profile = aws_iam_instance_profile.bastion_profile.name

  # Use a template file to provide user data for the EC2 instance.
  user_data = templatefile("${path.module}/bastion.sh.tftpl", {
    partition_number = 4
    extra_disk_size    = 20
  })
  
  # Replaces the user data if it changes, triggering a new instance launch.
  user_data_replace_on_change = true 

  # Configure the root EBS volume
  root_block_device {
    volume_size = 50           # Root volume size in GB default is 8GB, but we need 50GB for our use case.
    volume_type = "gp3"        # General Purpose SSD
    tags        = local.common_tags
  }

  # Apply common tags to the EC2 instance
  tags = local.common_tags
}
