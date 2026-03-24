module "mc-dev-cp-iam" {
  source     = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//bucket-iam?ref=bucket-iam/0.1"
  name       = google_storage_bucket.mc-dev-cp.name
  project_id = var.project
  iam_bindings = {
    "roles/storage.admin" : [
      "serviceAccount:svc-008@mock-platform.iam.gserviceaccount.com",
      "serviceAccount:svc-009@mock-platform.iam.gserviceaccount.com",
    ],
    "roles/storage.objectAdmin" : [
      "serviceAccount:svc-008@mock-platform.iam.gserviceaccount.com",
      "serviceAccount:svc-009@mock-platform.iam.gserviceaccount.com",
    ],
    "roles/storage.objectCreator" : [
      "serviceAccount:svc-008@mock-platform.iam.gserviceaccount.com",
      "serviceAccount:svc-009@mock-platform.iam.gserviceaccount.com",
    ]
  }
}


module "mc-ops-datafusion-dev-iam" {
  source     = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//bucket-iam?ref=bucket-iam/0.1"
  name       = google_storage_bucket.mc-ops-datafusion-dev-dev.name
  project_id = var.project
  iam_bindings = {
    "roles/storage.legacyBucketOwner" : [
      "serviceAccount:svc-010@mock-platform.iam.gserviceaccount.com"
    ],
    "roles/storage.objectAdmin" : [
      "serviceAccount:svc-011@mock-platform.iam.gserviceaccount.com",
    ]
  }
}

module "mc-ops-archive-dev-iam" {
  source     = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//bucket-iam?ref=bucket-iam/0.1"
  name       = google_storage_bucket.mc-ops-archive-dev.name
  project_id = var.project
  iam_bindings = {
    "roles/storage.legacyBucketReader" : [
      "group:group-004@example-client.com",
      "group:group-005@example-client.com",
      "serviceAccount:svc-012@mock-platform.iam.gserviceaccount.com",
      "group:group-006@example-client.com",
    ],
    "roles/storage.objectAdmin" : [
      "serviceAccount:svc-012@mock-platform.iam.gserviceaccount.com"
    ],
    "roles/storage.objectViewer" : [
      "group:group-006@example-client.com",
    ],
  }
}

resource "google_storage_bucket_iam_member" "storage_objectcreator_mc_ops_archive_dev" {
  bucket   = "mc-ops-archive-dev"
  role     = "roles/storage.objectCreator"
  for_each = toset(["user:john.does@company.com"])
  member   = each.value
}

