
data "aws_iam_policy_document" "website_policy" {
  for_each = var.bucket_names

  statement {
    sid    = "PublicReadForWebsite"
    effect = "Allow"

    principals {
      type        = "AWS"
      identifiers = ["*"]
    }

    actions = ["s3:GetObject"]

    resources = [
      "arn:aws:s3:::${each.value}/*"
    ]
  }
}

module "website_buckets" {
  for_each = var.bucket_names

  source = "git::https://github.com/rajtala12/All-Terraform-Module.git//terraform-aws-s3-bucket?ref=main"

  bucket = each.value
  region = var.aws_region

  website = {
    index_document = "index.html"
    error_document = "index.html"
  }

  # Public access is required for direct S3 website hosting.
  attach_public_policy    = true
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false

  attach_policy = true
  policy        = data.aws_iam_policy_document.website_policy[each.key].json

  tags = var.tags

  # This input is present in the module's current source.
  # putin_khuylo = true
}
