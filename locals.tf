# ============================================================
# locals.tf — Computed Local Values
# ============================================================
# Centralise derived values and naming logic here.
# Modules and resources reference locals instead of
# duplicating transformation logic.
# ============================================================

locals {
  # ----------------------------------------------------------
  # Slug helpers
  # Convert display names to Rootly-style kebab-case slugs.
  # These are used in data source lookups.
  # ----------------------------------------------------------

  team_slug    = replace(lower(trimspace(var.team_name)), " ", "-")
  service_slug = replace(lower(trimspace(var.service_name)), " ", "-")

  # ----------------------------------------------------------
  # Common description suffix
  # Appended to resource descriptions so operators can tell
  # which environment created a resource.
  # ----------------------------------------------------------

  env_suffix = "[env:${var.environment}] [managed-by:terraform]"

  # ----------------------------------------------------------
  # Enriched descriptions (display name + env tag)
  # ----------------------------------------------------------

  team_description_full    = "${var.team_description} ${local.env_suffix}"
  service_description_full = "${var.service_description} ${local.env_suffix}"
  workflow_description_full = "${var.workflow_description} ${local.env_suffix}"

  # ----------------------------------------------------------
  # Workflow command slug
  # Rootly requires a unique slug/command for each workflow.
  # Derive it from the name for consistency.
  # ----------------------------------------------------------

  workflow_command = replace(lower(trimspace(var.workflow_name)), " ", "-")
}
