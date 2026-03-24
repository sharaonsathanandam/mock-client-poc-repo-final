resource "google_storage_bucket_iam_member" "member" {
  bucket = "mock-dataeng-tfstate-remote"
  role   = "roles/storage.objectAdmin"
  member = "serviceAccount:svc-001@mock-platform.iam.gserviceaccount.com"
}
