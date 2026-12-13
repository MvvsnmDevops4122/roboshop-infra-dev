
# IAM Role for MySQL EC2 Instance
resource "aws_iam_role" "mysql_role" {
  name = "${var.project}-${var.environment}-mysql_role"

  # Define who can assume this IAM Role.
  # Allows EC2 instances to assume this role.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = ""
        Effect = "Allow"
        Action = "sts:AssumeRole"

        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  # Merge common tags with the resource-specific Name tag.
  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-mongodb"
    }
  )
}


# IAM Policy containing permissions for MySQL
resource "aws_iam_policy" "mysql_policy" {
  name        = "${var.project}-${var.environment}-mongodb"
  description = "IAM policy for MySQL role"

  # Read the policy template and replace dynamic values.
  policy = templatefile("${path.module}/my-sql-policy.json.tftpl", {
    account_id  = local.account_id
    project     = var.project
    environment = var.environment
  })

  # Apply common tags and a resource-specific Name tag.
  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-mongodb"
    }
  )
}


# Attach the IAM Policy to the IAM Role.
resource "aws_iam_role_policy_attachment" "mysql_policy-attach" {
  role       = aws_iam_role.mysql_role.name
  policy_arn = aws_iam_policy.mysql_policy.arn
}


# Create an Instance Profile to attach the IAM Role to EC2.
resource "aws_iam_instance_profile" "mysql_profile" {
  name = "${var.project}-${var.environment}-mysql"
  role = aws_iam_role.mysql_role.name
}



# IAM Role for Rabbitmq EC2 Instance
resource "aws_iam_role" "rabbitmq_role" {
  name = "${var.project}-${var.environment}-rabbitmq_role"

  # Define who can assume this IAM Role.
  # Allows EC2 instances to assume this role.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = ""
        Effect = "Allow"
        Action = "sts:AssumeRole"

        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  # Merge common tags with the resource-specific Name tag.
  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-rabbitmq"
    }
  )
}


# IAM Policy containing permissions for rabbitmq
resource "aws_iam_policy" "rabbitmq_policy" {
  name        = "${var.project}-${var.environment}-rabbitmq"
  description = "IAM policy for rabbitmq role"

  # Read the policy template and replace dynamic values.
  policy = templatefile("${path.module}/rabbitmq-policy.json.tftpl", {
    account_id  = local.account_id
    project     = var.project
    environment = var.environment
  })

  # Apply common tags and a resource-specific Name tag.
  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-rabbitmq"
    }
  )
}


# Attach the IAM Policy to the IAM Role.
resource "aws_iam_role_policy_attachment" "rabbitmq_policy-attach" {
  role       = aws_iam_role.rabbitmq_role.name
  policy_arn = aws_iam_policy.rabbitmq_policy.arn
}


# Create an Instance Profile to attach the IAM Role to EC2.
resource "aws_iam_instance_profile" "rabbitmq_profile" {
  name = "${var.project}-${var.environment}-rabbitmq"
  role = aws_iam_role.rabbitmq_role.name
}
