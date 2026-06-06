# ============================================================
# modules/team/variables.tf — Team Module Inputs
# ============================================================

variable "name" {
  description = "Display name of the Rootly team."
  type        = string

  validation {
    condition     = length(trimspace(var.name)) > 0
    error_message = "Team name must not be blank."
  }
}

variable "description" {
  description = "Human-readable description of the team."
  type        = string
  default     = ""
}
