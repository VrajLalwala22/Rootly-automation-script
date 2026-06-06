# ============================================================
# environments/dev/variables.tf — Dev Environment Variables
# ============================================================
# Mirrors root variables.tf — allows the environment to
# accept its own tfvars and forward them to the root module.
# ============================================================

variable "environment" {
  type    = string
  default = "dev"
}

variable "team_name" {
  type    = string
  default = "Playbook Automation"
}

variable "team_description" {
  type    = string
  default = ""
}

variable "service_name" {
  type    = string
  default = "Monitoring - Service Resources"
}

variable "service_description" {
  type    = string
  default = ""
}

variable "service_color" {
  type    = string
  default = "0EA5E9"
}

variable "severity_slug" {
  type    = string
  default = "sev3"
}

variable "playbooks" {
  type = map(object({
    title       = string
    description = optional(string, "")
  }))
  default = {
    monitoring = { title = "Monitoring Service Playbook" }
  }
}

variable "workflow_name" {
  type    = string
  default = "Alert to Incident Workflow"
}

variable "workflow_description" {
  type    = string
  default = ""
}

variable "workflow_enabled" {
  type    = bool
  default = true
}

variable "workflow_alert_sources" {
  type    = list(string)
  default = ["grafana"]
}

variable "incident_title" {
  type    = string
  default = "Monitoring alert incident"
}

variable "incident_summary" {
  type    = string
  default = "Automatically created from Grafana alert."
}

variable "incident_private" {
  type    = bool
  default = false
}
