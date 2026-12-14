resource "aws_s3_bucket_policy" "cloudfront" {
  for_each = local.bucket_names

  bucket = each.value
  policy = data.aws_iam_policy_document.website_policy[each.key].json
}