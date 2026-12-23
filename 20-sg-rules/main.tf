# Mongodb accepting connections from catalogue on port 27017

resource "aws_vpc_security_group_ingress_rule" "mongodb_catalogue" {
  security_group_id = local.mongodb_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.catalogue_sg_id # source, from where the traffic is coming
  from_port   = 27017
  ip_protocol = "tcp"
  to_port     = 27017
}

# Mongodb accepting connections from user on port 27017

resource "aws_vpc_security_group_ingress_rule" "mongodb_user" {
  security_group_id = local.mongodb_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.user_sg_id # source, from where the traffic is coming
  from_port   = 27017
  ip_protocol = "tcp"
  to_port     = 27017
}

# Mongodb accepting connections from bastion on port 27017

resource "aws_vpc_security_group_ingress_rule" "mongodb_bastion" {
  security_group_id = local.mongodb_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, from where the traffic is coming
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

# Redis accepting connections from user on port 6379

resource "aws_vpc_security_group_ingress_rule" "redis_user" {
  security_group_id = local.redis_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.user_sg_id # source, from where the traffic is coming
  from_port   = 6379
  ip_protocol = "tcp"
  to_port     = 6379
}

# Redis accepting connections from cart on port 6379

resource "aws_vpc_security_group_ingress_rule" "redis_cart" {
  security_group_id = local.redis_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.cart_sg_id # source, from where the traffic is coming
  from_port   = 6379
  ip_protocol = "tcp"
  to_port     = 6379
}

# Redis accepting connections from bastion on port 6379

resource "aws_vpc_security_group_ingress_rule" "redis_bastion" {
  security_group_id = local.redis_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, from where the traffic is coming
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}


# mysql accepting connections from shipping on port 3306

resource "aws_vpc_security_group_ingress_rule" "mysql_shipping" {
  security_group_id = local.mysql_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.shipping_sg_id # source, from where the traffic is coming
  from_port   = 3306
  ip_protocol = "tcp"
  to_port     = 3306
}


# mysql accepting connections from bastion on port 3306

resource "aws_vpc_security_group_ingress_rule" "mysql_bastion" {
  security_group_id = local.mysql_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, from where the traffic is coming
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}


# RabbitMQ accepting connections from payment on port 5672

resource "aws_vpc_security_group_ingress_rule" "rabbitmq_payment" {
  security_group_id = local.rabbitmq_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.payment_sg_id # source, from where the traffic is coming
  from_port   = 5672
  ip_protocol = "tcp"
  to_port     = 5672
}

# RabbitMQ accepting connections from bastion on port 5672

resource "aws_vpc_security_group_ingress_rule" "rabbitmq_bastion" {
  security_group_id = local.rabbitmq_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, from where the traffic is coming
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

# Catalogue accepting connections from backeend_alb on port 8080

resource "aws_vpc_security_group_ingress_rule" "catalogue_backend_alb" {
  security_group_id = local.catalogue_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.backend_alb_sg_id # source, from where the traffic is coming
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
 }

# Catalogue accepting connections from cart on port 8080

resource "aws_vpc_security_group_ingress_rule" "catalogue_cart" {
  security_group_id = local.catalogue_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.cart_sg_id # source, from where the traffic is coming
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

# Catalogue accepting connections from bastion on port 8080

resource "aws_vpc_security_group_ingress_rule" "catalogue_bastion" {
  security_group_id = local.catalogue_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, from where the traffic is coming
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
 }


# User accepting connections from backeend_alb on port 8080

resource "aws_vpc_security_group_ingress_rule" "user_backend_alb" {
  security_group_id = local.user_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.backend_alb_sg_id # source, from where the traffic is coming
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
 }

# User accepting connections from payment on port 8080

resource "aws_vpc_security_group_ingress_rule" "user_payment" {
  security_group_id = local.user_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.payment_sg_id # source, from where the traffic is coming
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

# User accepting connections from bastion on port 8080

resource "aws_vpc_security_group_ingress_rule" "user_bastion" {
  security_group_id = local.user_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, from where the traffic is coming
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

# Cart accepting connections from backend_alb on port 8080

resource "aws_vpc_security_group_ingress_rule" "cart_backend_alb" {
  security_group_id = local.cart_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.backend_alb_sg_id # source, from where the traffic is coming
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

# Cart accepting connections from payment on port 8080
resource "aws_vpc_security_group_ingress_rule" "cart_payment" {
  security_group_id = local.cart_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.payment_sg_id # source, from where the traffic is coming
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

# Cart accepting connections from shipping on port 8080
resource "aws_vpc_security_group_ingress_rule" "cart_shipping" {
  security_group_id = local.cart_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.shipping_sg_id # source, from where the traffic is coming
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

# Cart accepting connections from bastion on port 22
resource "aws_vpc_security_group_ingress_rule" "cart_bastion" {
  security_group_id = local.cart_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, from where the traffic is coming
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

# Shipping accepting connections from backend_alb on port 8080
resource "aws_vpc_security_group_ingress_rule" "shipping_backend_alb" {
  security_group_id = local.shipping_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.backend_alb_sg_id # source, from where the traffic is coming
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

# Shipping accepting connections from bastion on port 22
resource "aws_vpc_security_group_ingress_rule" "shipping_bastion" {
  security_group_id = local.shipping_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, from where the traffic is coming
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

# Payment accepting connections from backend_alb on port 8080
resource "aws_vpc_security_group_ingress_rule" "payment_backend_alb" {
  security_group_id = local.payment_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.backend_alb_sg_id # source, from where the traffic is coming
  from_port   = 8080
  ip_protocol = "tcp"
  to_port     = 8080
}

# Payment accepting connections from bastion on port 22
resource "aws_vpc_security_group_ingress_rule" "payment_bastion" {
  security_group_id = local.payment_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, from where the traffic is coming
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}


# Backend ALB accepting connections from Frontend on port 80
resource "aws_vpc_security_group_ingress_rule" "backend_alb_frontend" {
  security_group_id            = local.backend_alb_sg_id # Destination Security Group
  referenced_security_group_id = local.frontend_sg_id   # Source Security Group

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

  # Allow Frontend to access Backend ALB on port 80
  # to check whether the Backend API is working.
}

# Backend ALB accepting connections from Catalogue on port 80
resource "aws_vpc_security_group_ingress_rule" "backend_alb_catalogue" {
  security_group_id            = local.backend_alb_sg_id # Destination Security Group
  referenced_security_group_id = local.catalogue_sg_id   # Source Security Group

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

  # Allow Catalogue to access Backend ALB on port 80
  # to communicate with other backend services.
}


# Backend ALB accepting connections from User on port 80
resource "aws_vpc_security_group_ingress_rule" "backend_alb_user" {
  security_group_id            = local.backend_alb_sg_id # Destination Security Group
  referenced_security_group_id = local.user_sg_id       # Source Security Group

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

  # Allow User to access Backend ALB on port 80
  # to communicate with other backend services.
}


# Backend ALB accepting connections from Cart on port 80
resource "aws_vpc_security_group_ingress_rule" "backend_alb_cart" {
  security_group_id            = local.backend_alb_sg_id # Destination Security Group
  referenced_security_group_id = local.cart_sg_id       # Source Security Group

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

  # Allow Cart to access Backend ALB on port 80
  # to communicate with other backend services.
}

# Backend ALB accepting connections from Shipping on port 80
resource "aws_vpc_security_group_ingress_rule" "backend_alb_shipping" {
  security_group_id            = local.backend_alb_sg_id # Destination Security Group
  referenced_security_group_id = local.shipping_sg_id   # Source Security Group

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

  # Allow Shipping to access Backend ALB on port 80
  # to communicate with other backend services.
}


# Backend ALB accepting connections from Payment on port 80
resource "aws_vpc_security_group_ingress_rule" "backend_alb_payment" {
  security_group_id            = local.backend_alb_sg_id # Destination Security Group
  referenced_security_group_id = local.payment_sg_id    # Source Security Group

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

  # Allow Payment to access Backend ALB on port 80
  # to communicate with other backend services.
}

# Backend ALB accepting connections from Bastion on port 80
resource "aws_vpc_security_group_ingress_rule" "backend_alb_bastion" {
  security_group_id            = local.backend_alb_sg_id # Destination Security Group
  referenced_security_group_id = local.bastion_sg_id    # Source Security Group

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

  # Allow Bastion Host to access Backend ALB on port 80
  # for API testing and troubleshooting.
}

# Backend ALB accepting connections from VPN on port 80
resource "aws_vpc_security_group_ingress_rule" "backend_alb_vpn" {
  security_group_id            = local.backend_alb_sg_id # Destination Security Group
  referenced_security_group_id = local.vpn_sg_id        # Source Security Group

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

  # Allow VPN users to access Backend ALB on port 80
  # to check whether the Backend API is working.
}


# Frontend accepting connections from frontend_alb on port 80
resource "aws_vpc_security_group_ingress_rule" "frontend_frontend_alb" {
  security_group_id = local.frontend_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.frontend_alb_sg_id # source, from where the traffic is coming
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
 
}

# Frontend accepting connections from bastion on port 22
resource "aws_vpc_security_group_ingress_rule" "frontend_bastion" {
  security_group_id = local.frontend_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.bastion_sg_id # source, from where the traffic is coming
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
 
}

# Frontend accepting connections from vpn on port 22
resource "aws_vpc_security_group_ingress_rule" "frontend_vpn" {
  security_group_id = local.frontend_sg_id # destionation, where you are creating the rule

  referenced_security_group_id = local.vpn_sg_id # source, from where the traffic is coming
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
 
}

# Frontend_alb accepting connections from public on port 80
resource "aws_vpc_security_group_ingress_rule" "frontend_alb_public_http" {
  security_group_id = local.frontend_alb_sg_id # destionation, where you are creating the rule

  cidr_ipv4   = "0.0.0.0/0" # source, from where the traffic is coming
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
 
}

# Frontend_alb accepting connections from public on port 443
resource "aws_vpc_security_group_ingress_rule" "frontend_alb_public_https" {
  security_group_id = local.frontend_alb_sg_id # destionation, where you are creating the rule

  cidr_ipv4   = "0.0.0.0/0" # source, from where the traffic is coming
  from_port   = 443
  ip_protocol = "tcp"
  to_port     = 443
 
}


# Bastion accepting connections from mylaptop on port 22
resource "aws_vpc_security_group_ingress_rule" "bastion_mylaptop" {
  security_group_id = local.bastion_sg_id # destination, where you are creating the rule

  # Use the public IPv4 address of your laptop as the source for SSH access to the bastion host.
  cidr_ipv4   = "${chomp(data.http.my_ip.response_body)}/32"
  # referenced_security_group_id = local.vpn_sg_id

  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

# VPN Security Group Rules

# # Allow VPN traffic on TCP port 1194
# resource "aws_vpc_security_group_ingress_rule" "vpn_1194" {
#   security_group_id = local.vpn_sg_id # Destination security group

#   cidr_ipv4   = "0.0.0.0/0"
#   from_port   = 1194
#   ip_protocol = "tcp"
#   to_port     = 1194
# }

# # Allow access to the OpenVPN web interface on port 943
# resource "aws_vpc_security_group_ingress_rule" "vpn_943" {
#   security_group_id = local.vpn_sg_id # Destination security group

#   cidr_ipv4   = "0.0.0.0/0"
#   from_port   = 943
#   ip_protocol = "tcp"
#   to_port     = 943
# }

# # Allow HTTPS traffic on port 443
# resource "aws_vpc_security_group_ingress_rule" "vpn_443" {
#   security_group_id = local.vpn_sg_id # Destination security group

#   cidr_ipv4   = "0.0.0.0/0"
#   from_port   = 443
#   ip_protocol = "tcp"
#   to_port     = 443
# }

# # Allow SSH access only from the current public IP address
# resource "aws_vpc_security_group_ingress_rule" "vpn_ssh" {
#   security_group_id = local.vpn_sg_id # Destination security group

#   cidr_ipv4   = "${chomp(data.http.my_ipv4.response_body)}/32"
#   from_port   = 22
#   ip_protocol = "tcp"
#   to_port     = 22
# }






