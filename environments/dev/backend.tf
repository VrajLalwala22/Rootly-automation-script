# ============================================================
# environments/dev/backend.tf — Dev State Backend
# ============================================================
# For development, a local backend is fine.
# Switch to S3 when this environment needs to be shared.
#
# To migrate from local to S3:
#   1. Update the backend block below to "s3"
#   2. Run: terraform init -migrate-state
# ============================================================

terraform {
  backend "local" {
    path = "terraform.tfstate"
  }

  # --- Uncomment to use S3 for shared dev state ---
  # backend "s3" {
  #   bucket         = "your-tf-state-bucket-dev"
  #   key            = "rootly/dev/terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "terraform-state-lock"
  #   encrypt        = true
  # }
}
