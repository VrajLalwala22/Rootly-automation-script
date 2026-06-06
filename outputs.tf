# ============================================================
# outputs.tf — Root Module Outputs
# ============================================================
# Expose resource IDs so they can be referenced by:
#   - Remote state consumers (terraform_remote_state)
#   - CI/CD pipelines (terraform output -raw <name>)
#   - Operators verifying provisioned resources
# ============================================================

# ----------------------------------------------------------
# Team
# ----------------------------------------------------------

output "team_id" {
  description = "Rootly ID of the Playbook Automation team."
  value       = module.team.team_id
}

output "team_slug" {
  description = "Rootly slug of the Playbook Automation team."
  value       = module.team.team_slug
}

# ----------------------------------------------------------
# Service
# ----------------------------------------------------------

output "service_id" {
  description = "Rootly ID of the Monitoring - Service Resources service."
  value       = module.service.service_id
}

output "service_slug" {
  description = "Rootly slug of the Monitoring - Service Resources service."
  value       = module.service.service_slug
}

# ----------------------------------------------------------
# Severity
# ----------------------------------------------------------

output "severity_id" {
  description = "Rootly ID of the target severity (e.g. SEV3)."
  value       = data.rootly_severity.target.id
}

# ----------------------------------------------------------
# Playbooks
# ----------------------------------------------------------

output "playbook_ids" {
  description = "Map of playbook key → Rootly playbook ID for all provisioned playbooks."
  value       = { for k, pb in module.playbook : k => pb.playbook_id }
}

# ----------------------------------------------------------
# Workflow
# ----------------------------------------------------------

output "workflow_id" {
  description = "Rootly ID of the Alert-to-Incident workflow."
  value       = module.workflow_alert.workflow_id
}

output "workflow_task_id" {
  description = "Rootly ID of the Create-Incident task inside the workflow."
  value       = module.workflow_alert.workflow_task_id
}
