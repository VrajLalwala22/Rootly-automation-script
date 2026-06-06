# ============================================================
# modules/service/variables.tf — Service Module Inputs
# ============================================================

variable "name" {
  description = "Display name of the Rootly service."
  type        = string

  validation {
    condition     = length(trimspace(var.name)) > 0
    error_message = "Service name must not be blank."
  }
}

variable "description" {
  description = "Human-readable description of the service."
  type        = string
  default     = ""
}

variable "color" {
  description = "6-character hex color code for the service badge (without leading #)."
  type        = string
  default     = "0EA5E9"

  validation {
    condition     = can(regex("^[0-9A-Fa-f]{6}$", var.color))
    error_message = "color must be a 6-character hex string (e.g. 0EA5E9)."
  }
}

variable "team_id" {
  description = "Rootly team ID to associate as the owning team for this service. Set to null to skip."
  type        = string
  default     = null
}
