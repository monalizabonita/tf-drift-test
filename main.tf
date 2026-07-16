terraform {
  required_version = ">= 1.0"
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

resource "local_file" "app_config" {
  filename = "${path.module}/generated/app-config.json"
  content = jsonencode({
    environment  = "staging"
    log_level    = "info"
    max_workers  = 4
    feature_flag = false
  })
}

resource "local_file" "readme_stub" {
  filename = "${path.module}/generated/README.txt"
  content  = "Managed by Terraform. Do not edit by hand.\n"
}
