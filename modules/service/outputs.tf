# ============================================================
# modules/service/outputs.tf — Service Module Outputs
# ============================================================

output "service_id" {
  description = "Rootly internal ID of the provisioned service."
  value       = rootly_service.this.id
}

output "service_slug" {
  description = "Rootly slug of the provisioned service (auto-derived from name)."
  value       = rootly_service.this.slug
}

output "service_name" {
  description = "Display name of the provisioned service."
  value       = rootly_service.this.name
}
