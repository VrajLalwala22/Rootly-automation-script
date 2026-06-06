# ============================================================
# modules/team/outputs.tf — Team Module Outputs
# ============================================================

output "team_id" {
  description = "Rootly internal ID of the provisioned team."
  value       = rootly_team.this.id
}

output "team_slug" {
  description = "Rootly slug of the provisioned team (auto-derived from name)."
  value       = rootly_team.this.slug
}

output "team_name" {
  description = "Display name of the provisioned team."
  value       = rootly_team.this.name
}
