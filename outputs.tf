output "s3_bucket_name" {
  description = "S3 bucket name for data storage"
  value       = module.s3_storage.bucket_name
}

output "s3_bucket_arn" {
  description = "S3 bucket ARN for data storage"
  value       = module.s3_storage.bucket_arn
}

output "connector_arn" {
  description = "Transfer Connector ARN"
  value       = module.transfer_connector.connector_arn
}

output "connector_role_arn" {
  description = "Transfer Connector IAM role ARN"
  value       = module.transfer_connector.connector_role_arn
}