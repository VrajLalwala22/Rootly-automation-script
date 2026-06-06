# ============================================================
# main.tf — Root Module: Module Orchestration
# ============================================================
# This file wires together all child modules. The dependency
# graph is explicit: service and team are created first, then
# passed into playbooks and the workflow.
#
# To add resources:
#   1. Create or extend a module under modules/
#   2. Call it here with the appropriate variables
#   3. Expose outputs in outputs.tf
# ============================================================

# ----------------------------------------------------------
# Team Module
# Creates the "Playbook Automation" Rootly team.
# ----------------------------------------------------------

module "team" {
  source = "./modules/team"

  name        = var.team_name
  description = local.team_description_full
}

# ----------------------------------------------------------
# Service Module
# Creates the "Monitoring - Service Resources" Rootly service.
# ----------------------------------------------------------

module "service" {
  source = "./modules/service"

  name        = var.service_name
  description = local.service_description_full
  color       = var.service_color

  # Services often reference teams for ownership clarity.
  team_id = module.team.team_id
}

# ----------------------------------------------------------
# Playbooks Module
# Uses for_each to create one playbook per entry in the
# var.playbooks map. Add future playbooks (cpu, memory, disk)
# by updating terraform.tfvars — no code changes required.
# ----------------------------------------------------------

module "playbook" {
  source   = "./modules/playbook"
  for_each = var.playbooks

  title       = each.value.title
  description = each.value.description
  service_id  = module.service.service_id

  # Explicit dependency: service must exist before playbooks
  depends_on = [module.service]
}

# ----------------------------------------------------------
# Alert-to-Incident Workflow Module
# Creates the workflow that listens for Grafana alert events
# and automatically provisions a SEV3 incident.
# ----------------------------------------------------------

module "workflow_alert" {
  source = "./modules/workflow_alert"

  # Workflow identity
  name        = var.workflow_name
  description = local.workflow_description_full
  command     = local.workflow_command
  enabled     = var.workflow_enabled

  # Alert trigger configuration
  alert_sources = var.workflow_alert_sources

  # Incident task parameters — passed from looked-up IDs
  incident_title    = var.incident_title
  incident_summary  = var.incident_summary
  incident_private  = var.incident_private
  severity_id       = data.rootly_severity.target.id
  service_id        = module.service.service_id
  team_id           = module.team.team_id

  # Explicit dependencies
  depends_on = [module.team, module.service]
}
