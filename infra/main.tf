terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

resource "local_file" "deployment_manifest_summary" {
  filename = "${path.module}/generated/cluster-config.txt"
  content  = <<-EOT
    Application: ${var.app_name}
    Environment: ${var.environment}
    Replicas: ${var.replicas}
  EOT
}
