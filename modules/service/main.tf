# ============================================================
# modules/service/main.tf — Rootly Service Resource
# ============================================================
# Creates the Rootly service representing monitored
# infrastructure. Services are the primary grouping dimension
# for incidents and playbooks in Rootly.
# ============================================================

resource "rootly_service" "this" {
  name        = var.name
  description = var.description

  # Color is displayed as a badge in the Rootly UI.
  # Stored without the leading # character.
  color = "#${var.color}"

  # Optionally associate the owning team with this service.
  # This allows Rootly to auto-assign team members on alerts.
  # The team_ids field accepts a list for multi-team ownership.
  team_ids = var.team_id != null ? [var.team_id] : []
}
