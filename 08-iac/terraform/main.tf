terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

resource "local_file" "hello" {
  filename = "${path.module}/hello.txt"
  content  = "Hello, ${var.name}!"
}

resource "local_file" "env" {
  count    = length(var.environments)
  filename = "${path.module}/env-${var.environments[count.index]}.txt"
  content  = "Environment: ${var.environments[count.index]}"
}
