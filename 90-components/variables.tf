

# --------------------------------------------------------
# Project Name
# --------------------------------------------------------

variable "project" {
  default = "roboshop" # Name of the project
}


# --------------------------------------------------------
# Environment Name
# --------------------------------------------------------

variable "environment" {
  default = "dev" # Deployment environment (dev, uat, prod)
}


# --------------------------------------------------------
# Route 53 Hosted Zone ID
# --------------------------------------------------------

variable "zone_id" {
  default = "Z076746614D87GD4SF3TG" # Route 53 Hosted Zone ID
}


# --------------------------------------------------------
# Domain Name
# --------------------------------------------------------

variable "domain_name" {
  default = "mvvsnm.online" # Domain name used for DNS records
}



# --------------------------------------------------------
# Application Components Configuration
# --------------------------------------------------------

variable "components" {
  default = {
    frontend = {
      rule_priority = 10
      app_version   = "v4"
    }

    catalogue = {
      rule_priority = 20
      app_version   = "v4"
    }

    user = {
      rule_priority = 30
      app_version   = "v4"
    }

    cart = {
      rule_priority = 40
      app_version   = "v4"
    }

    shipping = {
      rule_priority = 50
      app_version   = "v4"
    }

    payment = {
      rule_priority = 60
      app_version   = "v4"
    }
  }
}
