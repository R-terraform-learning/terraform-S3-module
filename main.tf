resource "aws_s3_bucket" "sample_bucket" {
  #bucket = "my-tf-dev-bucket"
  bucket = var.bucket_name

  tags = {
    Name        = var.file_name
    Environment = var.env
  }
}
resource "aws_s3_bucket_public_access_block" "sample_bucket" {
  bucket = aws_s3_bucket.sample_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
#
#resource "aws_s3_bucket_acl" "sample_bucket" {
#  bucket = aws_s3_bucket.sample_bucket.id
# acl    = "private"
# }

resource "aws_s3_bucket_versioning" "versioning_example" {
  bucket = aws_s3_bucket.sample_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

data "aws_iam_policy_document" "R_s3_policy_statement" {
  statement {
    principals {
      type        = "AWS"
      identifiers = ["299602225603"]
    }

    actions = [
      "s3:GetObject",
      "s3:ListBucket",
    ]

    resources = [
      aws_s3_bucket.sample_bucket.arn,
      "${aws_s3_bucket.sample_bucket.arn}/*",
    ]
  }
}