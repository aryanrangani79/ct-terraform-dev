
terraform {
  required_version = ">= 1.5.7"
  # backend "s3" {
  #   name = 
  # }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "ct-terraform-dev"
      Environment = "dev"
      ManagedBy   = "Terraform"
      User        = "aryan_rangani"
      CoOwner     = "varun_pattani"
    }
  }
}
