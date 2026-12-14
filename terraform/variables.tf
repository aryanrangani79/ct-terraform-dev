
variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "bucket_names" {
  type = map(string)

  default = {
    website_one = "ct-s3-frontend1-use1-dev-1"
    website_two = "ct-s3-frontend2-use1-dev-2"
  }
}

variable "tags" {
  type = map(string)

  default = {
    Project     = "ct-terraform-dev"
    Environment = "dev"
    ManagedBy   = "Terraform"
    User        = "aryan_rangani"
    CoOwner     = "varun_pattani"
  }
}
variable "connect_instance_id" {
  description = "Existing Amazon Connect instance ID"
  type        = string
}

variable "force_destroy" {
  type        = bool
  default     = false
}