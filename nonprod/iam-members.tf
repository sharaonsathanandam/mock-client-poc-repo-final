resource "google_folder_iam_member" "sa-bq-user-prod" {
  for_each = toset([
    "serviceAccount:svc-002@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-003@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-004@mock-platform.iam.gserviceaccount.com"
  ])
  folder = var.folder_id
  role    = "roles/bigquery.user"
  member  = each.key
}

resource "google_folder_iam_member" "sa-bq-viewer-prod" {
  for_each = toset([
    "serviceAccount:svc-002@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-003@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-004@mock-platform.iam.gserviceaccount.com"
  ])
  folder = var.folder_id
  role    = "roles/bigquery.dataViewer"
  member  = each.key
}

resource "google_folder_iam_member" "sa-storage-admin-nonprod" {
  for_each = toset([
    "group:group-003@example-client.com",
  ])
  folder = var.folder_id
  role    = "roles/storage.admin"
  member  = each.key
}