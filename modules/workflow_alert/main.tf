# ============================================================
# modules/workflow_alert/main.tf — Alert-to-Incident Workflow
# ============================================================
# This module provisions two tightly coupled Rootly resources:
#
#   1. rootly_workflow_alert    — the workflow definition,
#                                 trigger, and conditions
#   2. rootly_workflow_task_create_incident — the "Create Incident"
#                                 action that fires when the
#                                 workflow is triggered
#
# The workflow listens for alert_created events where the
# source matches one of var.alert_sources (default: grafana).
# When triggered, it creates a SEV3 incident assigned to the
# configured team and service.
#
# Future expansion:
#   Add additional rootly_workflow_task_* resources in this
#   file (e.g. attach playbook, notify Slack, trigger Lambda)
#   by referencing the same workflow_id. Position values
#   determine task execution order.
# ============================================================

# ----------------------------------------------------------
# 1. Workflow definition — trigger & conditions
# ----------------------------------------------------------

resource "rootly_workflow_alert" "alert_to_incident" {
  name        = var.name
  description = var.description

  # Rootly requires a unique command slug per workflow.
  # Derived from the name via locals in the root module.
  command = var.command

  # Enable command feedback so responders can see workflow
  # execution status in the incident timeline.
  command_feedback_enabled = true

  # Do not repeat the workflow for the same alert (set to 0).
  repeat_condition_number_of_repeats = 0
  continuously_repeat                = false

  enabled  = var.enabled
  locked   = false   # Allow edits via Terraform; set true to prevent UI changes

  # Position controls display order in the Rootly workflows list.
  position = 1

  trigger_params {
    # Trigger type: "alert" listens to alert lifecycle events.
    trigger_type = "alert"

    # Which alert lifecycle events to watch.
    # "alert_created" fires when a new alert arrives in Rootly.
    triggers = ["alert_created"]

    # Match ALL conditions (vs ANY) — here only one condition
    # is active (source filter), so this has no practical effect
    # but is made explicit for clarity.
    alert_condition = "ALL"

    # Filter by alert source.
    # "IS" means: source must be in alert_sources list.
    alert_condition_source            = "IS"
    alert_condition_source_use_regexp = false
    alert_sources                     = var.alert_sources

    # No label filtering — match any alert label.
    alert_condition_label            = "ANY"
    alert_condition_label_use_regexp = false

    # No status filtering.
    alert_condition_status_use_regexp = false

    # No urgency filtering.
    alert_condition_urgency = "ANY"

    # No payload content filtering.
    alert_condition_payload            = "ANY"
    alert_condition_payload_use_regexp = false
  }
}

# ----------------------------------------------------------
# 2. Workflow Task — Create Incident
# ----------------------------------------------------------
# This task executes when the workflow above is triggered.
# It creates a Rootly incident with the configured defaults.
#
# To add more tasks (e.g. attach playbook, page on-call):
#   Add new rootly_workflow_task_* resources below,
#   referencing the same workflow_id and incrementing position.
# ----------------------------------------------------------

resource "rootly_workflow_task_create_incident" "create_incident" {
  # Link to the parent workflow
  workflow_id = rootly_workflow_alert.alert_to_incident.id

  name     = "Create an Incident"
  position = 1   # First (and currently only) task in the workflow

  # If this task fails, should the workflow continue?
  # false = stop workflow on failure (safer default)
  skip_on_failure = false
  enabled         = true

  task_params {
    task_type = "create_incident"

    # Incident metadata
    title   = var.incident_title
    summary = var.incident_summary

    # Classification
    severity_id = var.severity_id

    # Assignment — both service and team are required by the
    # workflow to ensure proper routing and on-call paging.
    service_ids = [var.service_id]
    group_ids   = [var.team_id]   # group_ids maps to Rootly teams

    # Visibility: false = visible to all workspace members
    private = var.incident_private

    # Custom field mappings — empty for now.
    # Add alert-to-incident field mappings here in the future,
    # e.g. map alert payload fields to incident custom fields.
    custom_fields_mapping = jsonencode({})
  }
}
