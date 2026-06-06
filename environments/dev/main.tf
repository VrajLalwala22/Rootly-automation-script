# ============================================================
# environments/dev/main.tf — Dev Environment Entry Point
# ============================================================
# Calls the root module with dev-specific configuration.
# The root module path is relative to this file's location.
# ============================================================

terraform {
  required_version = ">= 1.6.0"

  required_providers {
    rootly = {
      source  = "rootlyhq/rootly"
      version = "~> 1.0"
    }
  }
}

provider "rootly" {
  # Token read from ROOTLY_API_TOKEN environment variable
}

module "rootly" {
  source = "../../"  # Points to the root module

  # Pass all variables from the environment tfvars
  environment            = var.environment
  team_name              = var.team_name
  team_description       = var.team_description
  service_name           = var.service_name
  service_description    = var.service_description
  service_color          = var.service_color
  severity_slug          = var.severity_slug
  playbooks              = var.playbooks
  workflow_name          = var.workflow_name
  workflow_description   = var.workflow_description
  workflow_enabled       = var.workflow_enabled
  workflow_alert_sources = var.workflow_alert_sources
  incident_title         = var.incident_title
  incident_summary       = var.incident_summary
  incident_private       = var.incident_private
}
