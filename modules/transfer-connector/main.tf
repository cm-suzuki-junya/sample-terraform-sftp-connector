# Transfer Connector Module

# Create Transfer Connector
module "transfer_connectors" {
  source = "aws-ia/transfer-family/aws//modules/transfer-connectors"
  
  url         = "sftp://${var.sftp_host}:${var.sftp_port}"
  access_role = aws_iam_role.connector_role.arn
  
  user_secret_id = var.user_secret_id
  test_connector_post_deployment = true

  tags = {
    Name = var.connector_name
  }
}

resource "aws_iam_role" "connector_role" {
  name = "${var.connector_name}-connector-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "transfer.amazonaws.com"
        }
      }
    ]
  })

}

resource "aws_iam_role_policy" "connector_s3_policy" {
  name = "${var.connector_name}-s3-policy"
  role = aws_iam_role.connector_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:GetObjectVersion",
          "s3:GetObjectTagging",
          "s3:PutObjectTagging"
        ]
        Resource = "${var.s3_bucket_arn}/*"
      },
      {
        Effect = "Allow"
        Action = [
          "s3:ListBucket",
          "s3:GetBucketLocation"
        ]
        Resource = var.s3_bucket_arn
      }
    ]
  })
}

resource "aws_iam_role_policy" "connector_secrets_policy" {
  name = "${var.connector_name}-secrets-policy"
  role = aws_iam_role.connector_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "secretsmanager:GetSecretValue",
          "secretsmanager:DescribeSecret"
        ]
        Resource = var.user_secret_id
      }
    ]
  })
}




