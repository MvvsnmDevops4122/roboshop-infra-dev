resource "aws_instance" "catalogue_instance" {
  ami           = local.ami_id
  instance_type = "t3.micro"

  subnet_id              = local.private_subnet_ids
  vpc_security_group_ids = [local.catalogue_sg_id]

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-catalogue"
    }
  )  
}

resource "terraform_data" "catalogue" {

  # Re-run provisioners when the EC2 instance ID changes
  triggers_replace = [
    aws_instance.catalogue_instance.id
  ]

  # SSH connection details for the MongoDB EC2 instance
  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = aws_instance.catalogue_instance.private_ip
  }

  # Copy the bootstrap script to the EC2 instance
  provisioner "file" {
    source      = "${path.module}/bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  # Execute the bootstrap script to configure MongoDB
  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh",
      "sudo sh /tmp/bootstrap.sh catalogue ${var.environment} ${var.app_version}"
    ]
  }
}