# Define the project name
variable "project" {
  default = "roboshop"
}

# Define the deployment environment
variable "environment" {
  default = "dev"
}

# Define the Route 53 hosted zone ID
variable "zone_id" {
  default = "Z076746614D87GD4SF3TG"
}

# Define the domain name
variable "domain_name" {
  default = "mvvsnm.online"
}