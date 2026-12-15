
# --------------------------------------------------------
# Create Catalogue EC2 Instance
# --------------------------------------------------------

resource "aws_instance" "catalogue_instance" {
  ami           = local.ami_id      # AMI ID
  instance_type = "t3.micro"        # EC2 instance type

  subnet_id              = local.private_subnet_ids # Private subnet ID
  vpc_security_group_ids = [local.catalogue_sg_id]  # Attach Catalogue Security Group

  # Assign common tags and instance name
  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-catalogue"
    }
  )
}


# --------------------------------------------------------
# Configure Catalogue Application using Remote Provisioners
# --------------------------------------------------------

resource "terraform_data" "catalogue" {

  # Re-run provisioners when the EC2 instance ID changes
  triggers_replace = [
    aws_instance.catalogue_instance.id
  ]

  # SSH connection details for the Catalogue EC2 instance
  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = aws_instance.catalogue_instance.private_ip
  }

  # Copy bootstrap script to the EC2 instance
  provisioner "file" {
    source      = "${path.module}/bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  # Execute bootstrap script to configure Catalogue application
  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh",
      "sudo sh /tmp/bootstrap.sh catalogue ${var.environment} ${var.app_version}"
    ]
  }
}


# --------------------------------------------------------
# Stop Catalogue EC2 Instance
# --------------------------------------------------------

resource "aws_ec2_instance_state" "catalogue" {
  instance_id = aws_instance.catalogue_instance.id # Catalogue EC2 instance ID
  state       = "stopped"                           # Stop the instance after configuration

  # Ensure application configuration completes before stopping
  depends_on = [terraform_data.catalogue]
}


# --------------------------------------------------------
# Create AMI from Configured Catalogue Instance
# --------------------------------------------------------

resource "aws_ami_from_instance" "catalogue" {
  name               = "${local.common_name}-catalogue-${var.app_version}-${aws_instance.catalogue_instance.id}" # AMI name
  source_instance_id = aws_instance.catalogue_instance.id # Source EC2 instance ID

  # Create AMI after stopping the source instance
  depends_on = [aws_ec2_instance_state.catalogue]

  # Assign common tags and AMI name
  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-catalogue-${var.app_version}-${aws_instance.catalogue_instance.id}"
    }
  )
}


# --------------------------------------------------------
# Create Catalogue Launch Template
# --------------------------------------------------------

resource "aws_launch_template" "catalogue" {
  name = "${local.common_name}-catalogue" # Launch Template name

  image_id      = aws_ami_from_instance.catalogue.id # Use newly created Catalogue AMI
  instance_type = "t3.micro"                          # EC2 instance type

  # Terminate the instance when it is shut down
  instance_initiated_shutdown_behavior = "terminate"

  # Attach Catalogue Security Group
  vpc_security_group_ids = [local.catalogue_sg_id]

  # Update the default Launch Template version when configuration changes
  update_default_version = true

  # Apply tags to EC2 instances launched using this template
  tag_specifications {
    resource_type = "instance"

    tags = merge(
      local.common_tags,
      {
        Name = "${local.common_name}-catalogue"
      }
    )
  }

  # Apply tags to EBS volumes created with EC2 instances
  tag_specifications {
    resource_type = "volume"

    tags = merge(
      local.common_tags,
      {
        Name = "${local.common_name}-catalogue"
      }
    )
  }
}
