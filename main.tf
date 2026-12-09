
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }

  required_version = ">= 1.5.0"
}

# Define the application configuration
locals {
  application_config = <<-EOT
    Application: ${var.app_name}
    Environment: ${var.environment}
    Port: ${var.application_port}
    Managed By: Terraform
  EOT
}

# Create a local configuration file
resource "local_file" "application_config" {
  filename = "${path.module}/generated/app-config.txt"
  content  = local.application_config
}
