# ============================================================
# variables.tf — Root Module Input Variables
# ============================================================
# All configurable values live here. Provide values via
# terraform.tfvars or environment-specific tfvars files.
# ============================================================

# ------------------------------------------------------------
# Environment
# ------------------------------------------------------------

variable "environment" {
  description = "Deployment environment. Used in resource descriptions and tags."
  type        = string
  default     = "prod"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod."
  }
}

# ------------------------------------------------------------
# Team
# ------------------------------------------------------------

variable "team_name" {
  description = "Display name of the Rootly team that owns incidents."
  type        = string
  default     = "Playbook Automation"

  validation {
    condition     = length(trimspace(var.team_name)) > 0
    error_message = "team_name must not be blank."
  }
}

variable "team_description" {
  description = "Human-readable description of the team."
  type        = string
  default     = "Team responsible for automated playbook execution during incidents."
}

# ------------------------------------------------------------
# Service
# ------------------------------------------------------------

variable "service_name" {
  description = "Display name of the Rootly service associated with monitoring resources."
  type        = string
  default     = "Monitoring - Service Resources"

  validation {
    condition     = length(trimspace(var.service_name)) > 0
    error_message = "service_name must not be blank."
  }
}

variable "service_description" {
  description = "Human-readable description of the service."
  type        = string
  default     = "Encompasses all monitored infrastructure resources (CPU, memory, disk)."
}

variable "service_color" {
  description = "Hex color code for the service badge in the Rootly UI (without leading #)."
  type        = string
  default     = "0EA5E9"

  validation {
    condition     = can(regex("^[0-9A-Fa-f]{6}$", var.service_color))
    error_message = "service_color must be a 6-character hex string (e.g. 0EA5E9)."
  }
}

# ------------------------------------------------------------
# Severity
# ------------------------------------------------------------

variable "severity_slug" {
  description = "Slug of the Rootly severity to apply to auto-created incidents."
  type        = string
  default     = "sev3"

  validation {
    condition     = can(regex("^sev[0-9]+$", var.severity_slug))
    error_message = "severity_slug must match the pattern 'sevN' (e.g. sev1, sev3)."
  }
}

# ------------------------------------------------------------
# Playbooks
# ------------------------------------------------------------

variable "playbooks" {
  description = <<-EOT
    Map of playbooks to create. Each key becomes the Terraform resource
    local name. Add future playbooks (cpu, memory, disk) here without
    changing any other file.

    Example:
      playbooks = {
        monitoring = { title = "Monitoring Service Playbook" }
        cpu        = { title = "CPU Investigation" }
      }
  EOT

  type = map(object({
    title       = string
    description = optional(string, "")
  }))

  default = {
    monitoring = {
      title       = "Monitoring Service Playbook"
      description = "Standard runbook for incidents involving monitored infrastructure resources."
    }
  }

  validation {
    condition     = length(var.playbooks) > 0
    error_message = "At least one playbook must be defined."
  }

  validation {
    condition = alltrue([
      for k, v in var.playbooks : length(trimspace(v.title)) > 0
    ])
    error_message = "Every playbook entry must have a non-blank title."
  }
}

# ------------------------------------------------------------
# Alert-to-Incident Workflow
# ------------------------------------------------------------

variable "workflow_name" {
  description = "Display name of the alert-to-incident workflow."
  type        = string
  default     = "Alert to Incident Workflow"
}

variable "workflow_description" {
  description = "Human-readable description of what the workflow does."
  type        = string
  default     = "Automatically create a SEV3 incident for any Grafana alert."
}

variable "workflow_enabled" {
  description = "Whether the alert workflow is active. Set to false to pause automation."
  type        = bool
  default     = true
}

variable "workflow_alert_sources" {
  description = "List of alert source types that trigger the workflow (e.g. grafana, pagerduty)."
  type        = list(string)
  default     = ["grafana"]

  validation {
    condition     = length(var.workflow_alert_sources) > 0
    error_message = "At least one alert source must be specified."
  }
}

# ------------------------------------------------------------
# Incident Task Configuration
# ------------------------------------------------------------

variable "incident_title" {
  description = "Default title for auto-created incidents."
  type        = string
  default     = "Monitoring alert incident"

  validation {
    condition     = length(trimspace(var.incident_title)) > 0
    error_message = "incident_title must not be blank."
  }
}

variable "incident_summary" {
  description = "Summary text injected into auto-created incidents."
  type        = string
  default     = "Automatically created from Grafana alert."
}

variable "incident_private" {
  description = "If true, auto-created incidents are private (visible only to responders)."
  type        = bool
  default     = false
}
