resource "aws_iam_role" "mysql_role" {
  name = "${var.project}-${var.environment}-mysql_role"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "ec2.amazonaws.com" # Allows the EC2 service to assume(use) this IAM Role.
        }
      },
    ]
  })

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-mongodb"
    }
  )
}


resource "aws_iam_policy" "mysql_policy" {
  name        = "${var.project}-${var.environment}-mongodb"
  description = "IAM policy for mysql role"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  policy = templatefile("${path.module}/my-sql-policy.json" , {
    account_id  = local.account_id
    project = "${var.project}"
    environment = "${var.environment}"
  })
  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-mongodb"
    }
  )
}

resource "aws_iam_role_policy_attachment" "test-attach" {
  role       = aws_iam_role.mysql_role
  policy_arn = aws_iam_policy.mysql_policy
}

resource "aws_iam_instance_profile" "my_profile" {
  name = "${var.project}-${var.environment}-mongodb"
  role = aws_iam_role.mysql_role
}