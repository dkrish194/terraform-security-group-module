locals {
  common_tags = {
    ManagedBy = "Terraform"
    project = var.project
    environment = var.environment
  }
}