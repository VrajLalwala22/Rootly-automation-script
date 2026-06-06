# ============================================================
# environments/prod/backend.tf — Production State Backend
# ============================================================
# Production MUST use a remote backend with state locking.
# S3 + DynamoDB is the recommended setup for AWS-based teams.
#
# Setup steps:
#   1. Create an S3 bucket with versioning enabled:
#        aws s3api create-bucket --bucket your-tf-state-bucket \
#          --region us-east-1
#        aws s3api put-bucket-versioning --bucket your-tf-state-bucket \
#          --versioning-configuration Status=Enabled
#
#   2. Create a DynamoDB table for state locking:
#        aws dynamodb create-table \
#          --table-name terraform-state-lock \
#          --attribute-definitions AttributeName=LockID,AttributeType=S \
#          --key-schema AttributeName=LockID,KeyType=HASH \
#          --billing-mode PAY_PER_REQUEST
#
#   3. Fill in bucket, key, region below and run:
#        terraform init
# ============================================================

terraform {
  backend "s3" {
    bucket         = "your-tf-state-bucket"           # Replace with your bucket name
    key            = "rootly/prod/terraform.tfstate"
    region         = "us-east-1"                       # Replace with your AWS region
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }
}
