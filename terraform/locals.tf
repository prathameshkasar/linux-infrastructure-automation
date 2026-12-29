locals {
  instance_name = "${var.project_name}-${var.environment}-server"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    OS          = "RHEL-9"
  }
}
