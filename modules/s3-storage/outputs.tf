output "bucket_name" {
  description = "S3 bucket name for data storage"
  value       = aws_s3_bucket.data_storage.bucket
}

output "bucket_arn" {
  description = "S3 bucket ARN for data storage"
  value       = aws_s3_bucket.data_storage.arn
}