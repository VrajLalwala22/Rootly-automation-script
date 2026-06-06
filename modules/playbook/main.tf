# ============================================================
# modules/playbook/main.tf — Rootly Playbook Resource
# ============================================================
# Each instance of this module creates one Rootly playbook.
# The root module calls this with for_each over var.playbooks,
# so adding a new playbook only requires a tfvars change.
#
# Future expansion:
#   - Add playbook_step resources here once step APIs are stable.
#   - Add tag_ids for categorisation by alert type (cpu/memory/disk).
# ============================================================

resource "rootly_playbook" "this" {
  title       = var.title
  summary     = var.description != "" ? var.description : null

  # Associate the playbook with the monitoring service so it
  # surfaces automatically in relevant incident channels.
  service_ids = [var.service_id]
}
