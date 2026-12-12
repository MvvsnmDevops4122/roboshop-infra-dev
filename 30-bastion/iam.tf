# Create an IAM Role for the Bastion Host EC2 instance.
# Allows the Bastion Host EC2 instance to assume(use) this IAM Role

resource "aws_iam_role" "bastion_role" {
  name = local.common_tags.Name # roboshop-dev-bastion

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

  tags = local.common_tags
}

# Attach the AdministratorAccess policy to the bastion IAM role

resource "aws_iam_role_policy_attachment" "bastion_policy" {
  # Attach the IAM Role created above to this policy attachment.
  role       = aws_iam_role.bastion_role.name 
  # Attach the AWS managed policy "AdministratorAccess" to the bastion IAM role.
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess" # 
}

# Create an IAM Instance Profile for the Bastion Host.
# It acts as a container for the IAM Role and allows us to attach the role to an EC2 instance.

resource "aws_iam_instance_profile" "bastion_profile" {
  name = "bastion-profile"
  role = aws_iam_role.bastion_role.name
}

