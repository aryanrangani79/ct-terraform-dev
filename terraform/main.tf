
data "aws_caller_identity" "current" {}

locals {
  bucket_names = {
    website_one = "ct-s3-frontend1-use1-dev-1-${data.aws_caller_identity.current.account_id}"
    website_two = "ct-s3-frontend2-use1-dev-2-${data.aws_caller_identity.current.account_id}"
  }
}

# Look up existing S3 buckets.
# data "aws_s3_bucket" "frontend" {
#   for_each = local.bucket_names

#   bucket = each.value
# }

# Allow only the corresponding CloudFront distribution to read objects.
data "aws_iam_policy_document" "website_policy" {
  for_each = local.bucket_names

  statement {
    sid    = "AllowCloudFrontReadOnly"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    actions = [
      "s3:GetObject"
    ]

    resources = [
      "${module.website_buckets[each.key].bucket_arn}/*"
    ]

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceArn"

      values = [
        aws_cloudfront_distribution.frontend[each.key].arn
      ]
    }
  }
}

# Existing S3 buckets are managed by this module.
module "website_buckets" {
  for_each = local.bucket_names

  source = "git::https://github.com/rajtala12/All-Terraform-Module.git//terraform-aws-s3-bucket?ref=main"

  bucket        = each.value
  region        = var.aws_region
  force_destroy = var.force_destroy
  website = {
    index_document = "index.html"
    error_document = "index.html"
  }

  # Private S3 access through CloudFront OAC.
  attach_public_policy    = false
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true

  attach_policy = true
  policy        = data.aws_iam_policy_document.website_policy[each.key].json

  tags = var.tags
}
