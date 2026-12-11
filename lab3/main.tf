terraform {
  required_version = "= 1.10.3"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.84.0"
    }
  }

  backend "s3" {
    bucket       = "acs730-lab3-tfstate-384076796154"
    key          = "lab3/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_sqs_queue" "lab3_demo" {
  name                       = "acs730-lab3-demo-384076796154"
  visibility_timeout_seconds = 30
  message_retention_seconds  = 345600

  lifecycle {
    ignore_changes = [max_message_size]
  }

  tags = {
    Name        = "acs730-lab3-demo"
    Environment = "lab3"
    ManagedBy   = "Terraform"
    Purpose     = "Updated automatically by GitHub Actions"
  }
}
