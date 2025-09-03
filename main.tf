# Using existing SFTP server infrastructure

# S3 bucket for data storage
module "s3_storage" {
  source = "./modules/s3-storage"
}

# Transfer Connector to existing SFTP server
module "transfer_connector" {
  source = "./modules/transfer-connector"

  connector_name = var.connector_name
  
  # S3 configuration from s3-storage module
  s3_bucket_arn  = module.s3_storage.bucket_arn
  
  # SFTP configuration
  sftp_host               = var.sftp_host
  sftp_port               = var.sftp_port
  user_secret_id          = var.user_secret_id
}