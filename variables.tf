
variable "app_name" {
  description = "Name of the application"
  type        = string
  default     = "Customer Data Platform"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "production"
}

variable "application_port" {
  description = "Application listening port"
  type        = number
  default     = 8080
}
