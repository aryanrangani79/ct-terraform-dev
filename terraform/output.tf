
output "frontend_a_bucket" {
  description = "S3 bucket name for Frontend A"

  value = module.website_buckets["website_one"].s3_bucket_id
}

output "frontend_b_bucket" {
  description = "S3 bucket name for Frontend B"

  value = module.website_buckets["website_two"].s3_bucket_id
}

output "frontend_a_website_endpoint" {
  description = "Website endpoint for Frontend A"

  value = module.website_buckets["website_one"].s3_bucket_website_endpoint
}

output "frontend_b_website_endpoint" {
  description = "Website endpoint for Frontend B"

  value = module.website_buckets["website_two"].s3_bucket_website_endpoint
}
