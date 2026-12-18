

# --------------------------------------------------------
# Store Frontend ALB Certificate ARN in SSM Parameter Store
# --------------------------------------------------------
resource "aws_ssm_parameter" "frontend_alb_certificate_arn" {

  # Define the SSM parameter path using project and environment.
  name = "/${var.project}/${var.environment}/frontend_alb_certificate_arn"

  # Store the certificate ARN as a plain string value.
  type = "String"

  # Get the ARN of the ACM certificate.
  value = aws_acm_certificate.roboshop.arn
}