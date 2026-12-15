
# Create Backend Application Load Balancer
resource "aws_lb" "backend_alb" {
  name               = "${local.common_name}-backend-alb" # roboshop-dev-backend-alb
  internal           = true                               # Internal ALB (accessible within VPC)
  load_balancer_type = "application"                      # Application Load Balancer
  security_groups    = [local.backend_alb_sg_id]          # Attach Backend ALB Security Group
  subnets            = local.private_subnet_ids           # Deploy ALB in private subnets
# AWS determines the ALB's VPC from the selected subnets. aws_lb does not have a vpc_id argument.
  enable_deletion_protection = false # Disable deletion protection for practice

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-backend-alb"
    }
  )
}


# Create HTTP Listener for Backend ALB
resource "aws_lb_listener" "http_listener" {
  load_balancer_arn = aws_lb.backend_alb.arn # Attach Listener to Backend ALB
  port              = 80                     # Listen for HTTP traffic on port 80
  protocol          = "HTTP"                 # Use HTTP protocol

  # Return a fixed response for incoming requests
  default_action {
    type = "fixed-response" # Return a fixed response instead of forwarding traffic

    fixed_response {
      content_type = "text/html"                        # Response content type
      message_body = "<h1>Hi, I am from backend ALB</h1>" # Response message
      status_code  = "200"                               # HTTP success status code
    }
  }
}



# Create Wildcard DNS Record for Backend ALB

resource "aws_route53_record" "www" {
  zone_id = var.zone_id # Hosted Zone ID
  name    = "*.backend-alb-${var.environment}.${var.domain_name}" # Wildcard DNS name
  type    = "A" # IPv4 DNS record

  # Create Alias Record pointing to Backend ALB
  alias {
    name                   = aws_lb.backend_alb.dns_name # Backend ALB DNS name
    zone_id                = aws_lb.backend_alb.zone_id  # Backend ALB Hosted Zone ID
    evaluate_target_health = true                        # Check ALB target health
  }

  allow_overwrite = true # Allow overwriting an existing DNS record
}
