# ============================================================
# imports.tf — Import Blocks for Pre-Existing Resources
# ============================================================
# If your Rootly objects were created manually BEFORE this
# Terraform project, use these import blocks to bring them
# under Terraform management without destroying them.
#
# HOW TO USE:
# 1. Fill in the `id` field for each resource you want to import.
#    IDs can be found in the Rootly UI or via the Rootly API:
#      GET https://api.rootly.com/v1/teams
#      GET https://api.rootly.com/v1/services
#      GET https://api.rootly.com/v1/playbooks
#      GET https://api.rootly.com/v1/workflows
#
# 2. Run: terraform plan -generate-config-out=generated.tf
#    (Review generated.tf to verify Terraform's interpretation)
#
# 3. Run: terraform apply
#
# 4. After successful import, you can delete this file or
#    comment out the import blocks.
#
# NOTE: If a resource does NOT exist yet (first-time setup),
# comment out its import block — Terraform will create it fresh.
# ============================================================

# ----------------------------------------------------------
# Import: Team — Playbook Automation
# ----------------------------------------------------------
# Replace YOUR_TEAM_ID with the actual Rootly team ID.
# Example: "01GXY4Z1ABCDEFGH..."

# import {
#   to = module.team.rootly_team.this
#   id = "YOUR_TEAM_ID"
# }

# ----------------------------------------------------------
# Import: Service — Monitoring - Service Resources
# ----------------------------------------------------------
# Replace YOUR_SERVICE_ID with the actual Rootly service ID.

# import {
#   to = module.service.rootly_service.this
#   id = "YOUR_SERVICE_ID"
# }

# ----------------------------------------------------------
# Import: Playbook — Monitoring Service Playbook
# ----------------------------------------------------------
# The for_each key must match the key in var.playbooks.
# For the default "monitoring" key:

# import {
#   to = module.playbook["monitoring"].rootly_playbook.this
#   id = "YOUR_PLAYBOOK_ID"
# }

# Future playbooks (uncomment when adding):
# import {
#   to = module.playbook["cpu"].rootly_playbook.this
#   id = "YOUR_CPU_PLAYBOOK_ID"
# }

# import {
#   to = module.playbook["memory"].rootly_playbook.this
#   id = "YOUR_MEMORY_PLAYBOOK_ID"
# }

# import {
#   to = module.playbook["disk"].rootly_playbook.this
#   id = "YOUR_DISK_PLAYBOOK_ID"
# }

# ----------------------------------------------------------
# Import: Alert-to-Incident Workflow
# ----------------------------------------------------------

# import {
#   to = module.workflow_alert.rootly_workflow_alert.alert_to_incident
#   id = "YOUR_WORKFLOW_ID"
# }

# ----------------------------------------------------------
# Import: Create-Incident Workflow Task
# ----------------------------------------------------------

# import {
#   to = module.workflow_alert.rootly_workflow_task_create_incident.create_incident
#   id = "YOUR_WORKFLOW_TASK_ID"
# }
