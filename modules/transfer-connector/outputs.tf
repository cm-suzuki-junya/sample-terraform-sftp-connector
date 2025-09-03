output "connector_arn" {
  description = "Transfer Connector ARN"
  value       = module.transfer_connectors.connector_arn
}

output "connector_role_arn" {
  description = "Transfer Connector IAM role ARN"
  value       = aws_iam_role.connector_role.arn
}