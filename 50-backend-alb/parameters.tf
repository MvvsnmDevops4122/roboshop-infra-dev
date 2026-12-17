
# --------------------------------------------------
# Backend ALB Listener ARN
# --------------------------------------------------
# Stores the Backend ALB Listener ARN in AWS SSM Parameter Store.
# Other modules can retrieve this value whenever required.

resource "aws_ssm_parameter" "backend_alb_listener_arn" {
  # Parameter path: /project/environment/backend_alb_listener_arn
  name = "/${var.project}/${var.environment}/backend_alb_listener_arn"

  # String stores a single value.
  type = "String"

  # Gets the Listener ARN from the ALB Listener resource.
  value = aws_lb_listener.http_listener.arn
}




