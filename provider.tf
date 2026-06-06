# ============================================================
# provider.tf — Rootly Provider Configuration
# ============================================================
# The Rootly API token is read from the ROOTLY_API_TOKEN
# environment variable. Never hard-code tokens in .tf files.
#
# Set before running Terraform:
#   export ROOTLY_API_TOKEN="your-token-here"
#
# In CI/CD, inject the token as a masked/protected secret.
# ============================================================

provider "rootly" {
  # api_token is read automatically from ROOTLY_API_TOKEN env var.
  # You may also set it explicitly (not recommended for production):
  #   api_token = var.rootly_api_token

  # Optional: override the default API host if using a self-hosted
  # or EU instance of Rootly.
  # api_host = "https://api.rootly.com"
}
