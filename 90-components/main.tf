
# --------------------------------------------------------
# Create Application Components Using Reusable Module
# --------------------------------------------------------

module "component" {
  # Create a separate module instance for each component
  for_each = var.components

  # Path to the reusable Terraform component module
  # source = "../../terraform-roboshop-component"
  source = "git::https://github.com/MvvsnmDevops4122/terraform-roboshop-component.git?ref=main"

  # Pass project and environment details
  project     = var.project
  environment = var.environment

  # Pass component-specific details
  component     = each.key
  app_version   = each.value.app_version
  rule_priority = each.value.rule_priority
}
