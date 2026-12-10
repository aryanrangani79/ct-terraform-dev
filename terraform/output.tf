
output "frontend_a_bucket" {
  value = module.frontend_a_s3.bucket_id
}

output "frontend_b_bucket" {
  value = module.frontend_b_s3.bucket_id
}

output "website_bucket_names" {
  description = "Names of the created website buckets"

  value = {
    for name, bucket in module.website_buckets :
    name => bucket.s3_bucket_id
  }
}

output "website_endpoints" {
  description = "S3 static website endpoints"

  value = {
    for name, bucket in module.website_buckets :
    name => bucket.s3_bucket_website_endpoint
  }
}
