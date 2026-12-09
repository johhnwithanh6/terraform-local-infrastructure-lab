
output "application_name" {
  description = "Name of the deployed application"
  value       = var.app_name
}

output "deployment_environment" {
  description = "Environment being deployed"
  value       = var.environment
}

output "configuration_file" {
  description = "Location of generated configuration"
  value       = local_file.application_config.filename
}
