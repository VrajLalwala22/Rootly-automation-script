# ============================================================
# modules/team/main.tf — Rootly Team Resource
# ============================================================
# Creates the Rootly team that owns incidents created by the
# automated workflow. Teams group responders and can have
# on-call schedules attached (future expansion).
# ============================================================

resource "rootly_team" "this" {
  name        = var.name
  description = var.description

  # slug is auto-derived by Rootly from the name.
  # If you need a specific slug (e.g. for existing resource import),
  # set it explicitly: slug = var.slug
}
