
# Create frontend Application Load Balancer

resource "aws_lb" "frontend_alb" {
  name               = "${local.common_name}-frontend-alb" 
  internal           = false                               
  load_balancer_type = "application"                      
  security_groups    = [local.frontend_alb_sg_id]          
  subnets            = local.public_subnet_ids           

  enable_deletion_protection = false # Disable deletion protection for practice

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-frontend-alb"
    }
  )
}


# Create HTTP Listener for Backend ALB

resource "aws_lb_listener" "https_listener" {
  load_balancer_arn = aws_lb.frontend_alb.arn 
  port              = 443                     
  protocol          = "HTTPS"                 
  ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = local.frontend_alb_certificate_arn

  # Return a fixed response for incoming requests

  default_action {
    type = "fixed-response" # Return a fixed response instead of forwarding traffic

    fixed_response {
      content_type = "text/html"                        
      message_body = "<h1>Hi, I am from frontend ALB</h1>" 
      status_code  = "200"                               
    }
  }
}



resource "aws_route53_record" "frontend_alb_r53_record" {
  zone_id = var.zone_id # Hosted Zone ID
  name    = "${var.project}-${var.environment}.${var.domain_name}"  #roboshop-dev.mvvsnm.online
  type    = "A" 
  

  alias {
    name                   = aws_lb.frontend_alb.dns_name 
    zone_id                = aws_lb.frontend_alb.zone_id  
    evaluate_target_health = true                        
  }

  allow_overwrite = true # Allow overwriting an existing DNS record
}
