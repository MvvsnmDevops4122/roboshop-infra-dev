
resource "aws_instance" "mongodb_instance" {
  ami           = local.ami_id
  instance_type = "t3.micro"

  # Configure network settings
  subnet_id              = local.database_subnet_ids
  vpc_security_group_ids = [local.mongodb_sg_id]
 
  # Apply common tags to the EC2 instance
  tags = local.common_tags
}


# # Runs provisioners when the MongoDB EC2 instance changes
resource "terraform_data" "bootstrap" {

  # Replaces terraform_data when the MongoDB EC2 instance ID changes
  triggers_replace = [
    aws_instance.mongodb_instance.id
  ]

  # SSH connection details for the MongoDB EC2 instance
  connection {
    type     = "ssh"                              # Connection type
    user     = "ec2-user"                         # EC2 login username
    password = "DevOps321"                        # SSH password
    host     = aws_instance.mongodb_instance.private_ip # EC2 public IP
  }

  # Copy the local bootstrap script to the remote EC2 instance
  provisioner "file" {
    source      = "${path.module}/bootstrap.sh" # Local script path
    destination = "/tmp/bootstrap.sh"            # Remote script path
  }

  # Execute commands on the remote EC2 instance
  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh", # Give execute permission
      "sudo sh /tmp/bootstrap.sh"   # Execute the bootstrap script
    ]
  }
  
}