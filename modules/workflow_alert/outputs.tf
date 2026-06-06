# ============================================================
# modules/workflow_alert/outputs.tf — Workflow Module Outputs
# ============================================================

output "workflow_id" {
  description = "Rootly internal ID of the alert-to-incident workflow."
  value       = rootly_workflow_alert.alert_to_incident.id
}

output "workflow_name" {
  description = "Display name of the workflow."
  value       = rootly_workflow_alert.alert_to_incident.name
}

output "workflow_task_id" {
  description = "Rootly internal ID of the Create Incident task."
  value       = rootly_workflow_task_create_incident.create_incident.id
}
