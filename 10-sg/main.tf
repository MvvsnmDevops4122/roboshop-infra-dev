# module "mongodb_sg" {
#   source = "git::https://github.com/MvvsnmDevops4122/terraform-aws-sg.git" # Path to the Security Group module

#   # Input values passed from the root module to the child module
#   project     = var.project
#   environment = var.environment
#   sg_name     = var.mongodb_sg_name
#   vpc_id      = local.vpc_id

# }

# module "redis_sg" {
#   source = "git::https://github.com/MvvsnmDevops4122/terraform-aws-sg.git" # Path to the Security Group module

#   # Input values passed from the root module to the child module
#   project     = var.project
#   environment = var.environment
#   sg_name     = var.redis_sg_name
#   vpc_id      = local.vpc_id

# }  

module "sg" {
  count = length(var.sg_names) # Number of security groups to create
  source = "git::https://github.com/MvvsnmDevops4122/terraform-aws-sg.git" # Path to the Security Group module

  # Input values passed from the root module to the child module
  project     = var.project
  environment = var.environment
  # Access each security group name from the list and replace underscores with hyphens(backend_alb -> backend-alb)
  sg_name     = replace(var.sg_names[count.index], "_", "-") # Access each security group name from the list
  vpc_id      = local.vpc_id

}


