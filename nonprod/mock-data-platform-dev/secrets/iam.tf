resource "google_secret_manager_secret_iam_member" "secret-accessor" {
  for_each = toset([
    "group:group-056@example-client.com",
  ])
  project   = var.project
  secret_id = "mc-dp-ops-dev-automation-key"
  role      = "roles/secretmanager.secretAccessor"
  member    = each.key
}

resource "google_secret_manager_secret_iam_member" "secret-viewer" {
  for_each = toset([
    "group:group-056@example-client.com",
  ])
  project   = var.project
  secret_id = "mc-dp-ops-dev-automation-key"
  role      = "roles/secretmanager.viewer"
  member    = each.key
}