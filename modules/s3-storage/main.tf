# S3 Bucket Module for SFTP data storage
data "aws_caller_identity" "current" {}

# S3 bucket for data storage (always created)
resource "aws_s3_bucket" "data_storage" {
  bucket = "terraform-sample-sftp-connector-${data.aws_caller_identity.current.account_id}"

}


resource "aws_s3_bucket_public_access_block" "data_storage" {
  bucket = aws_s3_bucket.data_storage.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Access control is handled via IAM roles only (no bucket policy)


# IAM policies are now managed by the transfer-connector module