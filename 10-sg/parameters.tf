resource "aws_ssm_parameter" "sg_id" {

  # Create one SSM parameter for each Security Group
  count = length(var.sg_names)

  # SSM parameter name
  # Example: /roboshop/dev/mongodb_sg_id
  name = "/${var.project}/${var.environment}/${var.sg_names[count.index]}_sg_id"

  # Store the value as a string
  type = "String"

  # Get the Security Group ID from the corresponding module
  value = module.sg[count.index].sg_id

  # Allow overwriting an existing parameter
  overwrite = true
}
