variable "connector_name" {
  description = "Name of the Transfer Connector"
  type        = string
}

variable "s3_bucket_arn" {
  description = "ARN of the S3 bucket to use for data storage"
  type        = string
}

variable "sftp_host" {
  description = "SFTP server hostname"
  type        = string
}

variable "sftp_port" {
  description = "SFTP server port"
  type        = number
  default     = 22
}

variable "user_secret_id" {
  description = "ARN of the existing Secrets Manager secret containing SFTP credentials"
  type        = string
}




