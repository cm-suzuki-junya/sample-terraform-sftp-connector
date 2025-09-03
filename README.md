
## 概要

本リポジトリはTerraformのtransfer-familyを利用したSFTPコネクタの生成サンプルです。

https://registry.terraform.io/modules/aws-ia/transfer-family/aws/0.2.4

## 前提事項

- **SFTPサーバー**: 接続先のSFTPサーバーが稼働済みであること
- **認証情報**: AWS Secrets Managerに以下の形式でSFTP接続情報が登録済みであること
  
  
  ```json
  {
    "Username": "sftp-user",
    "PrivateKey": "xxxxxxx"
  }
  ```

## 必要なパラメータ

| パラメータ名 | 必須 | デフォルト値 | 説明 |
|-------------|------|-------------|------|
| `connector_name` | ✓ | `dev-transfer-connector` | Transfer Connectorの名前 |
| `sftp_host` | ✓ | - | 接続先SFTPサーバーのホスト名またはIPアドレス |
| `user_secret_id` | ✓ | - | SFTP認証情報を格納したSecrets ManagerのARN |
| `sftp_port` | - | `22` | SFTPサーバーのポート |

### 設定例
```hcl
# terraform.tfvars
connector_name = "production-sftp-connector"
sftp_host = "sftp.example.com"
sftp_port = 22
user_secret_id = "arn:aws:secretsmanager:ap-northeast-1:123456789012:secret:sftp-credentials-xxxxx"
```

## 生成されるリソース

| リソースタイプ | 名前 | 説明 |
|--------------|------|------|
| Transfer Connector | `{connector_name}` | SFTPサーバーとS3間のファイル転送を仲介 |
| S3 Bucket | `terraform-sample-sftp-connector-{AccountID}` | ファイル転送用ストレージ（パブリックアクセスブロック設定済み） |
| IAM Role | `{connector_name}-connector-role` | Transfer ConnectorのS3・Secrets Manager実行権限 |
| IAM Role | `transfer-connector-logging-role-sftp-connector` | CloudWatch Logsアクセス権限 |
| IAM Policy | `{connector_name}-s3-policy` | S3バケットへの読み書き権限 |
| IAM Policy | `{connector_name}-secrets-policy` | Secrets Managerからの認証情報読み取り権限 |

## 出力値

- `connector_arn`: Transfer ConnectorのARN
- `s3_bucket_name`: 作成されたS3バケット名
- `s3_bucket_arn`: S3バケットのARN
- `connector_role_arn`: Transfer Connector用IAMロールのARN

## 使用方法

```bash
# 設定ファイルを準備
cp terraform.tfvars.example terraform.tfvars
# terraform.tfvarsを編集

# デプロイ実行
terraform init
terraform plan
terraform apply
```