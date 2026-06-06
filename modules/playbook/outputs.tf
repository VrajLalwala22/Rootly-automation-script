# ============================================================
# modules/playbook/outputs.tf — Playbook Module Outputs
# ============================================================

output "playbook_id" {
  description = "Rootly internal ID of the provisioned playbook."
  value       = rootly_playbook.this.id
}

output "playbook_title" {
  description = "Title of the provisioned playbook."
  value       = rootly_playbook.this.title
}
