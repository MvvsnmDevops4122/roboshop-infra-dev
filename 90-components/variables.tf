
# Project name
variable "project" {
  default = "roboshop"
}

# Environment name (dev, uat, prod)
variable "environment" {
  default = "dev"
}

# Route 53 Hosted Zone ID
variable "zone_id" {
  default = "Z076746614D87GD4SF3TG"
}

# Domain name used for DNS records
variable "domain_name" {
  default = "mvvsnm.online"
}



variable "components" {
  default = {
    frontend = {
      rule_priority = 10
      app_version   = "v4"
    }

    user = {
      rule_priority = 20
      app_version   = "v4"
    }

    cart = {
      rule_priority = 30
      app_version   = "v4"
    }
  }
}