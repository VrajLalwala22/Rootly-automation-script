# ============================================================
# versions.tf — Terraform & Provider Version Constraints
# ============================================================
# Pin versions to ensure reproducible builds across all
# environments and CI/CD pipelines. Update these constraints
# deliberately after testing with newer versions.
# ============================================================

terraform {
  # Require Terraform 1.6+ for native import blocks and
  # improved error messages.
  required_version = ">= 1.6.0"

  required_providers {
    rootly = {
      source  = "rootlyhq/rootly"
      # Pin to a minor-version range. Update after verifying
      # compatibility with new provider releases.
      version = "~> 1.0"
    }
  }
}
