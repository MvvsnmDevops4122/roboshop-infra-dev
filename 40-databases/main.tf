
# -------------------------------------
# MongoDB EC2 Instance
# -------------------------------------
resource "aws_instance" "mongodb_instance" {
  ami           = local.ami_id
  instance_type = "t3.micro"

  # Configure network settings
  subnet_id              = local.database_subnet_ids
  vpc_security_group_ids = [local.mongodb_sg_id]

  # Apply common tags to the EC2 instance
  tags = local.common_tags
}

# -------------------------------------
# MongoDB Configuration
# -------------------------------------
# Run provisioners whenever the MongoDB EC2 instance changes
resource "terraform_data" "mongodb" {

  # Re-run provisioners when the EC2 instance ID changes
  triggers_replace = [
    aws_instance.mongodb_instance.id
  ]

  # SSH connection details for the MongoDB EC2 instance
  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = aws_instance.mongodb_instance.private_ip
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
      "sudo sh /tmp/bootstrap.sh mongodb ${var.environment}"
    ]
  }
}

# -------------------------------------
# Redis EC2 Instance
# -------------------------------------
resource "aws_instance" "redis_instance" {
  ami           = local.ami_id
  instance_type = "t3.micro"

  # Configure network settings
  subnet_id              = local.database_subnet_ids
  vpc_security_group_ids = [local.mongodb_sg_id]

  # Apply common tags and Redis instance name
  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-redis"
    }
  )
}

# -------------------------------------
# Redis Configuration
# -------------------------------------
# Run provisioners whenever the Redis EC2 instance changes
resource "terraform_data" "redis" {

  # Re-run provisioners when the EC2 instance ID changes
  triggers_replace = [
    aws_instance.redis_instance.id
  ]

  # SSH connection details for the Redis EC2 instance
  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = aws_instance.redis_instance.private_ip
  }

  # Copy the bootstrap script to the EC2 instance
  provisioner "file" {
    source      = "${path.module}/bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  # Execute the bootstrap script to configure Redis
  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh",
      "sudo sh /tmp/bootstrap.sh redis ${var.environment}"
    ]
  }
}

# -------------------------------------
# MySQL EC2 Instance
# -------------------------------------
resource "aws_instance" "mysql_instance" {
  ami           = local.ami_id
  instance_type = "t3.micro"

  # Configure network settings
  subnet_id              = local.database_subnet_ids
  vpc_security_group_ids = [local.mysql_sg_id]

  # Attach IAM Instance Profile to the EC2 instance
  iam_instance_profile = aws_iam_instance_profile.mysql_profile.name

  # Apply common tags and MySQL instance name
  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-mysql"
    }
  )
}

# -------------------------------------
# MySQL Configuration
# -------------------------------------
# Run provisioners whenever the MySQL EC2 instance changes
resource "terraform_data" "mysql" {

  # Re-run provisioners when the EC2 instance ID changes
  triggers_replace = [
    aws_instance.mysql_instance.id
  ]

  # SSH connection details for the MySQL EC2 instance
  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = aws_instance.mysql_instance.private_ip
  }

  # Copy the bootstrap script to the EC2 instance
  provisioner "file" {
    source      = "${path.module}/bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  # Execute the bootstrap script to configure MySQL
  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh",
      "sudo sh /tmp/bootstrap.sh mysql ${var.environment}"
    ]
  }
}

# -------------------------------------
# RabbitMQ EC2 Instance
# -------------------------------------
resource "aws_instance" "rabbitmq_instance" {
  ami           = local.ami_id
  instance_type = "t3.micro"

  # Configure network settings
  subnet_id              = local.database_subnet_ids
  vpc_security_group_ids = [local.rabbitmq_sg_id]

  # Attach IAM Instance Profile to the EC2 instance
  iam_instance_profile = aws_iam_instance_profile.rabbitmq_profile.name

  # Apply common tags and RabbitMQ instance name
  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-rabbitmq"
    }
  )
}

# -------------------------------------
# RabbitMQ Configuration
# -------------------------------------
# Run provisioners whenever the RabbitMQ EC2 instance changes
resource "terraform_data" "rabbitmq" {

  # Re-run provisioners when the EC2 instance ID changes
  triggers_replace = [
    aws_instance.rabbitmq_instance.id
  ]

  # SSH connection details for the RabbitMQ EC2 instance
  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = aws_instance.rabbitmq_instance.private_ip
  }

  # Copy the bootstrap script to the EC2 instance
  provisioner "file" {
    source      = "${path.module}/bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  # Execute the bootstrap script to configure RabbitMQ
  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh",
      "sudo sh /tmp/bootstrap.sh rabbitmq ${var.environment}"
    ]
  }
}
