
terraform {
  backend "s3" {
    bucket       = "ct-terraform-state-501046919017-use1-dev"
    key          = "ct-terraform/dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
