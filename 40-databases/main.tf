
resource "aws_instance" "mongodb_instance" {
  ami           = local.ami_id
  instance_type = "t3.micro"

  # Configure network settings
  subnet_id              = local.database_subnet_ids
  vpc_security_group_ids = [local.mongodb_sg_id]
 
  # Apply common tags to the EC2 instance
  tags = local.common_tags
}
