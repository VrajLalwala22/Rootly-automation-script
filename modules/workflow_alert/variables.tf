# ============================================================
# modules/workflow_alert/variables.tf — Workflow Module Inputs
# ============================================================

# ------------------------------------------------------------
# Workflow identity
# ------------------------------------------------------------

variable "name" {
  description = "Display name of the alert workflow."
  type        = string

  validation {
    condition     = length(trimspace(var.name)) > 0
    error_message = "Workflow name must not be blank."
  }
}

variable "description" {
  description = "Human-readable description of what this workflow does."
  type        = string
  default     = ""
}

variable "command" {
  description = "Unique kebab-case command slug for this workflow (must be unique across the org)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.command))
    error_message = "command must be lowercase alphanumeric with hyphens only (e.g. alert-to-incident-workflow)."
  }
}

variable "enabled" {
  description = "Whether the workflow is active. Set false to pause without deleting."
  type        = bool
  default     = true
}

# ------------------------------------------------------------
# Alert trigger configuration
# ------------------------------------------------------------

variable "alert_sources" {
  description = "List of alert source identifiers that trigger this workflow (e.g. [\"grafana\"])."
  type        = list(string)

  validation {
    condition     = length(var.alert_sources) > 0
    error_message = "At least one alert source must be specified."
  }
}

# ------------------------------------------------------------
# Incident task parameters
# ------------------------------------------------------------

variable "incident_title" {
  description = "Default title for incidents created by the workflow task."
  type        = string

  validation {
    condition     = length(trimspace(var.incident_title)) > 0
    error_message = "incident_title must not be blank."
  }
}

variable "incident_summary" {
  description = "Summary text for incidents created by the workflow task."
  type        = string
  default     = ""
}

variable "incident_private" {
  description = "Whether incidents created by this task are private."
  type        = bool
  default     = false
}

variable "severity_id" {
  description = "Rootly severity ID to assign to auto-created incidents."
  type        = string

  validation {
    condition     = length(trimspace(var.severity_id)) > 0
    error_message = "severity_id must not be blank."
  }
}

variable "service_id" {
  description = "Rootly service ID to associate with auto-created incidents."
  type        = string

  validation {
    condition     = length(trimspace(var.service_id)) > 0
    error_message = "service_id must not be blank."
  }
}

variable "team_id" {
  description = "Rootly team ID (group_id) to assign to auto-created incidents."
  type        = string

  validation {
    condition     = length(trimspace(var.team_id)) > 0
    error_message = "team_id must not be blank."
  }
}
