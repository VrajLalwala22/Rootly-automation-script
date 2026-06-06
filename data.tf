# ============================================================
# data.tf — Shared Data Sources
# ============================================================
# Data sources look up existing Rootly objects that are not
# managed by this Terraform project (e.g. built-in severities).
# Resources that ARE managed here are referenced via module
# outputs rather than data sources.
# ============================================================

# ----------------------------------------------------------
# Severity lookup
# SEV3 is a built-in Rootly severity. We look it up by slug
# rather than hard-coding its ID, so the code works across
# different Rootly organisations.
# ----------------------------------------------------------

data "rootly_severity" "target" {
  slug = var.severity_slug
}
