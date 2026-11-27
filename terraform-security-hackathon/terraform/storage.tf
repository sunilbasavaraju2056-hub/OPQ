resource "aws_s3_bucket" "application" {
  bucket = "hackathon-app-data-example-unique"
  tags   = local.common_tags
}

resource "aws_s3_bucket_public_access_block" "application" {
  bucket = aws_s3_bucket.application.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_acl" "application" {
  bucket = aws_s3_bucket.application.id
  acl    = "public-read"
}
