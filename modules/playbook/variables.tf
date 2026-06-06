# ============================================================
# modules/playbook/variables.tf — Playbook Module Inputs
# ============================================================

variable "title" {
  description = "Title of the Rootly playbook (shown in the Rootly UI)."
  type        = string

  validation {
    condition     = length(trimspace(var.title)) > 0
    error_message = "Playbook title must not be blank."
  }
}

variable "description" {
  description = "Optional description / summary for the playbook."
  type        = string
  default     = ""
}

variable "service_id" {
  description = "Rootly service ID to associate this playbook with."
  type        = string

  validation {
    condition     = length(trimspace(var.service_id)) > 0
    error_message = "service_id must not be blank. Provide the ID from the service module output."
  }
}
