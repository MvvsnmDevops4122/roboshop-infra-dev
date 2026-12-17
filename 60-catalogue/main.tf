
# --------------------------------------------------------
# Create Catalogue EC2 Instance
# --------------------------------------------------------

resource "aws_instance" "catalogue_instance" {
  ami           = local.ami_id      # AMI ID
  instance_type = "t3.micro"        # EC2 instance type

  subnet_id              = local.private_subnet_id # Private subnet ID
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

# --------------------------------------------------------
# Create Catalogue Target Group
# --------------------------------------------------------

resource "aws_lb_target_group" "catalogue" {
  name        = "${local.common_name}-catalogue-TG" # Target Group name
  target_type = "instance"                          # Register EC2 instances using instance IDs
  port        = 8080                                # Backend application port
  protocol    = "HTTP"                              # Communication protocol
  vpc_id      = local.vpc_id                        # VPC where targets are located

  deregistration_delay = 10 # Wait 10 seconds before deregistering the target

  # Configure Target Group Health Check
  health_check {
    healthy_threshold   = 2         # Successful checks required to mark target healthy
    unhealthy_threshold = 2         # Failed checks required to mark target unhealthy
    timeout             = 5         # Maximum time to wait for a health check response
    interval            = 10        # Time between health checks
    matcher             = "200-299" # Successful HTTP response codes
    path                = "/health" # Health check URL path
    port                = 8080      # Port used for health checks
    protocol            = "HTTP"    # Health check protocol
  }
}


# --------------------------------------------------------
# Create Catalogue Auto Scaling Group
# --------------------------------------------------------

resource "aws_autoscaling_group" "catalogue" {
  name                      = "${local.common_name}-catalogue-ASG" # Auto Scaling Group name
  max_size                  = 5                                    # Maximum EC2 instances
  min_size                  = 1                                    # Minimum EC2 instances
  desired_capacity          = 2                                    # Start with two EC2 instances
  health_check_grace_period = 120                                  # Wait 120 seconds before acting on health check failures
  health_check_type         = "ELB"                                 # Use Load Balancer health checks
  force_delete              = true                                 # Allow deletion without waiting for instances to terminate

  # Attach Launch Template

  launch_template {
    id      = aws_launch_template.catalogue.id # Catalogue Launch Template ID
    version = "$Latest"                        # Use the latest Launch Template version
  }

  # Select private subnets for launching EC2 instances
  vpc_zone_identifier = local.private_subnet_ids

  # Attach Catalogue Target Group
  target_group_arns = [aws_lb_target_group.catalogue.arn]

  # Configure Instance Refresh
  instance_refresh {
    strategy = "Rolling" # Replace instances gradually

    preferences {
      min_healthy_percentage = 50 # Maintain at least 50% healthy instances during refresh
    }

    triggers = ["launch_template"] # Start refresh when Launch Template changes
  }

  
  # Apply Tags to Auto Scaling Group and EC2 Instances
  dynamic "tag" {
    for_each = merge(
      local.common_tags,
      {
        Name = "${local.common_name}-catalogue"
      }
    )

    content {
      key                 = tag.key   # Tag name
      value               = tag.value # Tag value
      propagate_at_launch = true      # Apply tags to launched EC2 instances
    }
  }

 
  # Configure Delete Timeout

  timeouts {
    delete = "15m" # Wait up to 15 minutes for deletion
  }
}



# --------------------------------------------------------
# Create Catalogue Auto Scaling Policy and attach to Catalogue ASG
# --------------------------------------------------------

resource "aws_autoscaling_policy" "catalogue" {
  name                   = "${local.common_name}-catalogue-policy" # Scaling policy name
  autoscaling_group_name = aws_autoscaling_group.catalogue.name     # Attach policy to Catalogue ASG

  policy_type = "TargetTrackingScaling" # Automatically scale based on a target metric


  # Configure Target Tracking
  
  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization" # Monitor average CPU utilization
    }

    target_value = 75.0 # Maintain average CPU utilization around 75%
  }

  cooldown = 120 # Wait 120 seconds before another scaling activity
}



# --------------------------------------------------------
# Create Catalogue ALB Listener Rule and attach to Backend ALB Listener
# --------------------------------------------------------

resource "aws_lb_listener_rule" "catalogue" {
  listener_arn = local.backend_alb_listener_arn # Attach rule to Backend ALB Listener
  priority     = 99                             # Rule priority

  # --------------------------------------------------------
  # Forward Traffic to Catalogue Target Group
  # --------------------------------------------------------

  action {
    type             = "forward"                         # Forward incoming requests
    target_group_arn = aws_lb_target_group.catalogue.arn # Catalogue Target Group ARN
  }

  # --------------------------------------------------------
  # Configure Host-Based Routing
  # --------------------------------------------------------

  condition {
    host_header {
      values = ["catalogue.backend-alb-${var.environment}.${var.domain_name}"] # Match Catalogue hostname
      # catalogue.backend-alb-dev.daws92s.store
    }
  }
}


# --------------------------------------------------------
# Delete Stopped Catalogue EC2 Instance
# --------------------------------------------------------

resource "terraform_data" "catalogue-delete" {

  # Re-run when the Catalogue EC2 instance ID changes
  triggers_replace = [
    aws_instance.catalogue_instance.id
  ]

  # Wait until the Auto Scaling Policy is created
  depends_on = [aws_autoscaling_policy.catalogue]

  # --------------------------------------------------------
  # Terminate Catalogue EC2 Instance
  # --------------------------------------------------------

  provisioner "local-exec" {
    command = "aws ec2 terminate-instances --instance-ids ${aws_instance.catalogue_instance.id}"
  }
}
