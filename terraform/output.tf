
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
output "vp_hotel_contact_flow_arn" {
  value = data.aws_connect_contact_flow.vp_hotel.arn
}

output "vp_hotel_api_id" {
  value = data.aws_api_gateway_rest_api.vp_hotel.id
}

output "vp_hotel_api_arn" {
  value = data.aws_api_gateway_rest_api.vp_hotel.arn
}

output "frontend_cloudfront_urls" {
  value = {
    for name, distribution in aws_cloudfront_distribution.frontend :
    name => "https://${distribution.domain_name}"
  }
}

output "frontend_cloudfront_distribution_ids" {
  value = {
    for name, distribution in aws_cloudfront_distribution.frontend :
    name => distribution.id
  }
}

output "bucket_arn" {
  value = aws_s3_bucket.this[0].arn
}

output "bucket_regional_domain_name" {
  value = aws_s3_bucket.this[0].bucket_regional_domain_name
}