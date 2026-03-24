resource "google_project_iam_member" "sa-dp-de-kms-dev" {
  for_each = toset([
    "serviceAccount:svc-038@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-039@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-040@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-041@mock-platform.iam.gserviceaccount.com"
  ])
  project = var.project
  role    = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member  = each.key
}

resource "google_project_iam_member" "gcp-supplychain-datasci-dev" {
  for_each = toset([
    "group:group-029@example-client.com",
    "group:group-007@example-client.com",
    "group:group-030@example-client.com",
    #"group:group-031@example-client.com",
    "serviceAccount:svc-042@mock-platform.iam.gserviceaccount.com",
    "group:group-014@example-client.com",
    "group:group-032@example-client.com",
    "group:group-016@example-client.com",
	  "group:group-017@example-client.com",
    "group:group-016@example-client.com",
    "group:group-033@example-client.com",
    "serviceAccount:svc-043@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-044@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-045@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-046@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-047@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-048@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-049@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-050@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-051@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-052@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-053@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-054@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-055@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-023@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-056@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-057@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-058@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-059@mock-platform.iam.gserviceaccount.com"
  ])
  project = var.project
  role    = "roles/composer.user"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-cloud-functions-developer-dev" {
  for_each = toset([
    "serviceAccount:svc-008@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-009@mock-platform.iam.gserviceaccount.com",
    "group:group-011@example-client.com",
    "group:group-034@example-client.com",
    "group:group-035@example-client.com",
    "group:group-036@example-client.com",
    "group:group-014@example-client.com",
    "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/cloudfunctions.developer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-logging-viewer-dev" {
  for_each = toset([
    "serviceAccount:svc-008@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-009@mock-platform.iam.gserviceaccount.com",
    "group:group-007@example-client.com",
    "group:group-011@example-client.com",
    "group:group-034@example-client.com",
    "group:group-037@example-client.com",
    #"group:group-031@example-client.com",
  ])
  project = var.project
  role    = "roles/logging.viewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-bq-viewer-dev" {
  for_each = toset([
    "serviceAccount:svc-060@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-061@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-062@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-030@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-063@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-064@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-034@mock-platform.iam.gserviceaccount.com",
    "group:group-030@example-client.com",
    "group:group-038@example-client.com",
    "group:group-007@example-client.com",
    "group:group-014@example-client.com",
    "group:group-035@example-client.com",
    #"group:group-031@example-client.com",
    #"group:group-039@example-client.com",
    "serviceAccount:svc-065@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-005@mock-platform.iam.gserviceaccount.com",
    "group:group-040@example-client.com",
    "serviceAccount:svc-048@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-049@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-006@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-066@mock-platform.iam.gserviceaccount.com",
    "group:group-030@example-client.com",
    "serviceAccount:svc-067@mock-platform.iam.gserviceaccount.com",
    "group:group-003@example-client.com",
    "serviceAccount:svc-068@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/bigquery.dataViewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-bq-user-dev" {
  for_each = toset([
    "serviceAccount:svc-060@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-034@mock-platform.iam.gserviceaccount.com",
    #"group:group-031@example-client.com",
    "group:group-041@example-client.com"
  ])
  project = var.project
  role    = "roles/bigquery.user"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-bq-metadataviewer-dev" {
  for_each = toset([
    "group:group-042@example-client.com",
    "serviceAccount:svc-064@mock-platform.iam.gserviceaccount.com",
    "group:group-040@example-client.com",
    "group:group-032@example-client.com",
    "group:group-043@example-client.com",
    "serviceAccount:svc-069@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-067@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/bigquery.metadataViewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-bq-readSessionUser-dev" {
  for_each = toset([
    "group:group-037@example-client.com",
    "serviceAccount:svc-005@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-006@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/bigquery.readSessionUser"
  member  = each.key
}

resource "google_project_iam_member" "gr-entscv-serviceUsageViewer-nonprod" {
  for_each = toset([
    "group:group-017@example-client.com",
    "group:group-010@example-client.com",
    "group:group-011@example-client.com",
    "group:group-014@example-client.com",
    "group:group-044@example-client.com",
  ])
  project = var.project
  role    = "roles/serviceusage.serviceUsageViewer"
  member  = each.key
}

resource "google_project_iam_member" "gr-cloudaicompanion-nonprod" {
  for_each = toset([
    "group:group-010@example-client.com",
    "group:group-011@example-client.com",
    "group:group-014@example-client.com",
    "group:group-044@example-client.com",
  ])
  project = var.project
  role    = "roles/cloudaicompanion.user"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-bq-admin-dev" {
  for_each = toset([
    "group:group-037@example-client.com",
    "group:group-011@example-client.com",
    "group:group-034@example-client.com",
    "serviceAccount:svc-043@mock-platform.iam.gserviceaccount.com",
    "group:group-009@example-client.com",
  ])
  project = var.project
  role    = "roles/bigquery.admin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-storage-admin-dev" {
  for_each = toset([
    "group:group-037@example-client.com",
    "group:group-011@example-client.com",
    "group:group-034@example-client.com",
    "group:group-038@example-client.com",
    "group:group-045@example-client.com",
    "serviceAccount:svc-070@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-071@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-072@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-073@mock-platform.iam.gserviceaccount.com",
    "group:group-009@example-client.com",
    
  ])
  project = var.project
  role    = "roles/storage.admin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-composer-admin-dev" {
  for_each = toset([
    "group:group-037@example-client.com",
    "group:group-011@example-client.com",
    "group:group-034@example-client.com",
    "group:group-036@example-client.com",
    "group:group-038@example-client.com",
    "serviceAccount:svc-072@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-073@mock-platform.iam.gserviceaccount.com",
    "group:group-009@example-client.com",
  ])
  project = var.project
  role    = "roles/composer.admin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-df-admin-dev" {
  for_each = toset([
    "group:group-037@example-client.com",
    "group:group-011@example-client.com",
    "group:group-034@example-client.com",
    "group:group-036@example-client.com",
    "group:group-038@example-client.com",
    "serviceAccount:svc-013@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-074@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-051@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-075@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-076@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-059@mock-platform.iam.gserviceaccount.com",
    "group:group-009@example-client.com",
    "group:group-003@example-client.com",
    "group:group-008@example-client.com",
    "group:group-046@example-client.com",
  ])
  project = var.project
  role    = "roles/datafusion.admin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-monitoring-viewer-dev" {
  for_each = toset([
    "group:group-037@example-client.com",
    "group:group-011@example-client.com",
    "group:group-034@example-client.com"
  ])
  project = var.project
  role    = "roles/monitoring.viewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-dataflow-developer-dev" {
  for_each = toset([
    "group:group-037@example-client.com",
    "group:group-011@example-client.com",
    "group:group-034@example-client.com",
    "group:group-036@example-client.com",
    "serviceAccount:svc-033@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-005@mock-platform.iam.gserviceaccount.com",
    "group:group-009@example-client.com",
    "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/dataflow.developer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-dataproc-viewer-dev" {
  for_each = toset([
    "group:group-037@example-client.com",
    "group:group-011@example-client.com",
    "group:group-034@example-client.com",
    "group:group-036@example-client.com",
    "group:group-035@example-client.com",
    "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/dataproc.viewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-dataproc-admin-dev" {
  for_each = toset([
    "group:group-009@example-client.com",
  ])
  project = var.project
  role    = "roles/dataproc.admin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-cloudfunctions-admin-dev" {
  for_each = toset([
    "group:group-037@example-client.com",
    "group:group-011@example-client.com",
    "group:group-034@example-client.com",
    "group:group-036@example-client.com",
    "group:group-009@example-client.com",
  ])
  project = var.project
  role    = "roles/cloudfunctions.admin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-storage-objectViewer-dev" {
  for_each = toset([
  "serviceAccount:svc-034@mock-platform.iam.gserviceaccount.com",
  "group:group-040@example-client.com",
  "group:group-035@example-client.com",
  "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/storage.objectViewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-df-viewer-dev" {
  for_each = toset([
    "group:group-007@example-client.com",
    "group:group-014@example-client.com",
    "group:group-017@example-client.com",
    "group:group-023@example-client.com",
    "group:group-047@example-client.com"
  ])
  project = var.project
  role    = "roles/datafusion.viewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-cloudfunctions-viewer-dev" {
  for_each = toset([
    "group:group-007@example-client.com",
    #"group:group-031@example-client.com",
  ])
  project = var.project
  role    = "roles/cloudfunctions.viewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-pubsub-viewer-dev" {
  for_each = toset([
    "group:group-007@example-client.com",
    #"group:group-031@example-client.com",
    "group:group-037@example-client.com",
  ])
  project = var.project
  role    = "roles/pubsub.viewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-dataflow-viewer-dev" {
  for_each = toset([
    "group:group-007@example-client.com"
  ])
  project = var.project
  role    = "roles/dataflow.viewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-logging-writer-dev" {
  for_each = toset([
    "group:group-007@example-client.com",
    "group:group-035@example-client.com",
    #"group:group-031@example-client.com",
    "group:group-034@example-client.com",
    "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/logging.configWriter"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-monitoring-alertPolicyEditor-dev" {
  for_each = toset([
    "group:group-007@example-client.com",
    #"group:group-031@example-client.com",
    "group:group-037@example-client.com",
    "group:group-009@example-client.com",
  ])
  project = var.project
  role    = "roles/monitoring.alertPolicyEditor"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-monitoring-dashboardEditor-dev" {
  for_each = toset([
    "group:group-007@example-client.com",
    #"group:group-031@example-client.com",
  ])
  project = var.project
  role    = "roles/monitoring.dashboardEditor"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-monitoring-editor-dev" {
  for_each = toset([
    "group:group-007@example-client.com",
    "group:group-035@example-client.com",
    #"group:group-031@example-client.com",
    "group:group-037@example-client.com",
    "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/monitoring.editor"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-bq-jobUser-dev" {
  for_each = toset([
    "group:group-007@example-client.com",
    "group:group-030@example-client.com",
    "group:group-014@example-client.com",
    "serviceAccount:svc-030@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-033@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-065@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-077@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-006@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-071@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-055@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-078@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-068@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-079@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/bigquery.jobUser"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-bucket-storageBrowser-dev" {
  for_each = toset([
    "group:group-007@example-client.com",
    "group:group-036@example-client.com",
    #"group:group-031@example-client.com",
    "group:group-040@example-client.com",
    "group:group-020@example-client.com",
    "serviceAccount:svc-023@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-030@mock-platform.iam.gserviceaccount.com",
    "group:group-048@example-client.com"
  ])
  project = var.project
  role    = "organizations/100000000002/roles/storageBrowser"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-gcp-tredence-analytics-dev" {
  for_each = toset([
    "group:group-030@example-client.com"
  ])
  project = var.project
  role    = "roles/bigquery.metadataViewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-gcp-tredence-datagov-dev" {
  for_each = toset([
    "group:group-049@example-client.com"
  ])
  project = var.project
  role    = "roles/datacatalog.admin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-browser-dev" {
  for_each = toset([
    "group:group-016@example-client.com",
    "group:group-009@example-client.com",
  ])
  project = var.project
  role    = "roles/browser"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-dataOwner-dev" {
  for_each = toset([
    "group:group-036@example-client.com"
  ])
  project = var.project
  role    = "roles/bigquery.dataOwner"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-objectAdminr-dev" {
  for_each = toset([
    "group:group-036@example-client.com",
    "serviceAccount:svc-006@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-018@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-050@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-051@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-055@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-076@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-059@mock-platform.iam.gserviceaccount.com"
  ])
  project = var.project
  role    = "roles/storage.objectAdmin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-pubsub-edit-dev" {
  for_each = toset([
    "group:group-036@example-client.com",
    "serviceAccount:svc-033@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-013@mock-platform.iam.gserviceaccount.com",
    "group:group-014@example-client.com",
    "group:group-049@example-client.com",
    "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/pubsub.editor"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-secret-admin-dev" {
  for_each = toset([
    "group:group-034@example-client.com",
    "group:group-009@example-client.com",
  ])
  project = var.project
  role    = "roles/secretmanager.admin"
  member  = each.key
}

resource "google_project_iam_member" "secret-accessor-dev" {
  for_each = toset([
    "serviceAccount:svc-080@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-037@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/secretmanager.secretAccessor"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-datastore-owner-dev" {
  for_each = toset([
    "group:group-009@example-client.com",
  ])
  project = var.project
  role    = "roles/datastore.owner"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-secret-viewer-dev" {
  for_each = toset([
    "group:group-034@example-client.com",
    "group:group-014@example-client.com",
    "group:group-009@example-client.com",
    "serviceAccount:svc-080@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/secretmanager.viewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-composer-environment-viewer-dev" {
  for_each = toset([
    "group:group-050@example-client.com",
    "serviceAccount:svc-074@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/composer.environmentAndStorageObjectViewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-notebooks-admin-dev" {
  for_each = toset([
    "group:group-011@example-client.com"
  ])
  project = var.project
  role    = "roles/notebooks.admin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-cluster-viewer-dev" {
  for_each = toset([
    "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/container.clusterViewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-container-viewer-dev" {
  for_each = toset([
    "group:group-003@example-client.com"
 ])
  project = var.project
  role    = "roles/container.viewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-datastream-admin-dev" {
  for_each = toset([
    "serviceAccount:svc-070@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-006@mock-platform.iam.gserviceaccount.com",
    "group:group-011@example-client.com",
    "group:group-009@example-client.com",
  ])
  project = var.project
  role    = "roles/datastream.admin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-serviceaccount-user-dev" {
  for_each = toset([
    "group:group-036@example-client.com",
    "serviceAccount:svc-033@mock-platform.iam.gserviceaccount.com",
    "group:group-009@example-client.com",
    "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/iam.serviceAccountUser"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-dataplex-serviceagent-dev" {
  for_each = toset([
    "serviceAccount:svc-081@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/dataplex.serviceAgent"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-bq-data-editor-dev" {
  for_each = toset([
    "serviceAccount:svc-030@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-033@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-077@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-006@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-055@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-059@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-082@mock-platform.iam.gserviceaccount.com",
    "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/bigquery.dataEditor"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-datastore-user-dev" {
  for_each = toset([
    #"group:group-031@example-client.com",
    "group:group-036@example-client.com",
    "group:group-014@example-client.com",
    "group:group-037@example-client.com",
    "serviceAccount:svc-083@mock-platform.iam.gserviceaccount.com",
    "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/datastore.user"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-composer-env-dev" {
  for_each = toset([
    "group:group-035@example-client.com",
    "group:group-051@example-client.com",
    "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/composer.environmentAndStorageObjectAdmin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-composer-v2ext-dev" {
  for_each = toset([
    "serviceAccount:svc-084@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-085@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/composer.ServiceAgentV2Ext"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-composer-sharedvpc-dev" {
  for_each = toset([
    "serviceAccount:svc-084@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/composer.sharedVpcAgent"
  member  = each.key
}

resource "google_project_iam_member" "mc-dp-ops-dataplex-nonprod-consumer-role" {
  for_each = toset([
    "serviceAccount:svc-034@mock-platform.iam.gserviceaccount.com",
    "group:group-009@example-client.com",
    "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/serviceusage.serviceUsageConsumer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-datastore-viewer-dev" {
  for_each = toset([
    #"group:group-031@example-client.com",
    "group:group-037@example-client.com",
  ])
  project = var.project
  role    = "roles/datastore.viewer"
  member  = each.key
}

/*resource "google_project_iam_member" "sa-dp-de-object-admin-dev" {
  for_each = toset([
    "group:group-031@example-client.com"
  ])
  project = var.project
  role    = "roles/storage.objectAdmin"
  member  = each.key
}*/

resource "google_project_iam_member" "sa-dp-de-composer-worker-dev" {
  for_each = toset([
    "group:group-037@example-client.com",
    "group:group-010@example-client.com",
    "serviceAccount:svc-043@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/composer.worker"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-dataflow-admin-dev" {
  for_each = toset([
    "group:group-036@example-client.com",
  ])
  project = var.project
  role    = "roles/dataflow.admin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-apikey-viewer-dev" {
  for_each = toset([
    "group:group-036@example-client.com"
  ])
  project = var.project
  role    = "roles/serviceusage.apiKeysViewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-oauthconfig-editor-dev" {
  for_each = toset([
    "group:group-036@example-client.com",
  ])
  project = var.project
  role    = "roles/oauthconfig.editor"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-dataflow-worker-dev" {
  for_each = toset([
    "serviceAccount:svc-033@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/dataflow.worker"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-token-creator-dev" {
  for_each = toset([
    "group:group-010@example-client.com",
    "serviceAccount:svc-080@mock-platform.iam.gserviceaccount.com"
  ])
  project = var.project
  role    = "roles/iam.serviceAccountTokenCreator"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-compute-admin-dev" {
  for_each = toset([
    "group:group-036@example-client.com",
  ])
  project = var.project
  role    = "roles/compute.admin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-dmz2de-airt-dev" {
  for_each = toset([
    "serviceAccount:svc-031@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/iap.httpsResourceAccessor"
  member  = each.key
}

resource "google_project_iam_member" "bbi-iam-role" {
  for_each = toset([
    "group:group-009@example-client.com",
  ])
  project = var.project
  role    = "roles/iam.securityAdmin"
  member  = each.key
}

resource "google_project_iam_member" "mc-dp-ops-analyticcs-hub-admin-dev" {
  for_each = toset([
    "group:group-010@example-client.com"

  ])
  project = var.project
  role    = "roles/analyticshub.admin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-df-runner-dev" {
  for_each = toset([
    "serviceAccount:svc-070@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-071@mock-platform.iam.gserviceaccount.com",
    "group:group-046@example-client.com",
  ])
  project = var.project
  role    = "roles/datafusion.runner"
  member  = each.key
}

resource "google_project_iam_binding" "airflow-view" {
  project = var.project
  role    = "organizations/100000000002/roles/airflowView"

  members = [
    "group:group-040@example-client.com",
  ]
}

resource "google_project_iam_binding" "dataform-admin-iam" {
  project = var.project
  role    = "roles/dataform.admin"

  members = [
    "group:group-011@example-client.com",
  ]
}

resource "google_project_iam_member" "pubsub-viewer-dev" {
  for_each = toset([
    "group:group-008@example-client.com"
  ])
  project = var.project
  role    = "roles/pubsub.viewer"
  member  = each.key
}

resource "google_project_iam_binding" "bucket-get-dev" {
  project = var.project
  role    = "organizations/100000000002/roles/storageBucketGet"

  members = [
    "group:group-020@example-client.com",
    "serviceAccount:svc-018@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-050@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-023@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-030@mock-platform.iam.gserviceaccount.com"
  ]
}

resource "google_project_iam_member" "sa-dp-de-pubsub-publisher-dev" {
  for_each = toset([
    "serviceAccount:svc-041@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-028@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-039@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-080@mock-platform.iam.gserviceaccount.com"
  ])
  project = var.project
  role    = "roles/pubsub.publisher"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-pubsub-subscriber-dev" {
  for_each = toset([
    "serviceAccount:svc-041@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/pubsub.subscriber"
  member  = each.key
}

resource "google_project_iam_member" "storage-buckets-dev" {
  for_each = toset([
    "serviceAccount:svc-086@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "organizations/100000000002/roles/storageBuckets"
  member  = each.key
}

resource "google_project_iam_member" "vertexSearchCreateDS-dev" {
  for_each = toset([
    "group:group-011@example-client.com",
  ])
  project = var.project
  role    = "organizations/100000000002/roles/vertexSearchCreateDS"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-composer-environment-developer-dev" {
  for_each = toset([
    "serviceAccount:svc-021@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-055@mock-platform.iam.gserviceaccount.com",
    "group:group-047@example-client.com",
    "serviceAccount:svc-057@mock-platform.iam.gserviceaccount.com",
    "group:group-032@example-client.com",
    "group:group-045@example-client.com",
    "group:group-046@example-client.com",
    "group:group-008@example-client.com"
  ])
  project = var.project
  role    = "roles/datafusion.developer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-serviceUsageAdmin-dev" {
  for_each = toset([
    "group:group-009@example-client.com",
  ])
  project = var.project
  role    = "roles/serviceusage.serviceUsageAdmin"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-datalineage-dev" {
  for_each = toset([
    "serviceAccount:svc-087@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-088@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/datalineage.producer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-stream-viewer-dev" {
  for_each = toset([
    "group:group-044@example-client.com",
  ])
  project = var.project
  role    = "roles/datastream.viewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-disc-engine-dev" {
  for_each = toset([
    "group:group-011@example-client.com",
  ])
  project = var.project
  role    = "roles/discoveryengine.editor"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-disc-engine-admin" {
  for_each = toset([
    "group:group-011@example-client.com",
  ])
  project = var.project
  role    = "roles/discoveryengine.admin"
  member  = each.key
}

resource "google_project_iam_member" "mc-dp-ops-cmpsr-dev" {
  for_each = toset([
    "group:group-023@example-client.com",
    "group:group-045@example-client.com",
    "serviceAccount:svc-089@mock-platform.iam.gserviceaccount.com",
    "group:group-028@example-client.com"
  ])
  project = var.project
  role    = "roles/composer.user"
  member  = each.key
}


resource "google_project_iam_member" "mc-dp-ops-cfsa-dev" {
  for_each = toset([
    "serviceAccount:svc-090@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/cloudfunctions.serviceAgent"
  member  = each.key
}

resource "google_project_iam_member" "datafusion-browser-dev" {
  for_each = toset([
    "group:group-052@example-client.com"
  ])
  project = var.project
  role    = "organizations/100000000002/roles/dataFusionBrowser"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-rd-df-cicd-test" {
  project = var.project
  role    = "roles/bigquery.dataViewer"
  member  = "serviceAccount:svc-072@mock-platform.iam.gserviceaccount.com"
}

resource "google_project_iam_member" "google-sheet-access-dev" {
  project = var.project
  role    = "roles/gsuiteaddons.developer"
  member  = "serviceAccount:svc-005@mock-platform.iam.gserviceaccount.com"
}

resource "google_project_iam_member" "artifactregistryview-dev" {
  for_each = toset([
  "group:group-009@example-client.com",
  "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/artifactregistry.reader"
  member  = each.key
}

resource "google_project_iam_member" "fine-grained-reader-dev" {
  project = var.project
  role    = "roles/datacatalog.categoryFineGrainedReader"
  member  = "serviceAccount:svc-005@mock-platform.iam.gserviceaccount.com"
}


resource "google_project_iam_member" "cloud-hub-operator-dev" {
  for_each = toset([
  "group:group-035@example-client.com",
  "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/cloudhub.operator"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-eventarc-receiver-dev" {
  for_each = toset([
    "serviceAccount:svc-028@mock-platform.iam.gserviceaccount.com"
  ])
  project = var.project
  role    = "roles/eventarc.eventReceiver"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-de-cloud-run-invoke-dev" {
  for_each = toset([
    "group:group-035@example-client.com",
    "group:group-003@example-client.com",
    "serviceAccount:svc-032@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-091@mock-platform.iam.gserviceaccount.com"
  ])
  project = var.project
  role    = "roles/run.invoker"
  member  = each.key
}

resource "google_project_iam_member" "cf-cloud-run-developer-dev" {
  for_each = toset([
    "group:group-035@example-client.com",
    "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/run.developer"
  member  = each.key
}

resource "google_project_iam_member" "cf-cloud-build-editor-dev" {
  for_each = toset([
    "group:group-035@example-client.com",
    "group:group-003@example-client.com"
  ])
  project = var.project
  role    = "roles/cloudbuild.builds.editor"
  member  = each.key
}

resource "google_project_iam_member" "sa-edior-role-dev" {
  for_each = toset([
    "serviceAccount:svc-028@mock-platform.iam.gserviceaccount.com"
  ])
  project = var.project
  role    = "roles/editor"
  member  = each.key
}

resource "google_project_iam_member" "sa-view-role-dev" {
  for_each = toset([
    "group:group-053@example-client.com"
  ])
  project = var.project
  role    = "roles/viewer"
  member  = each.key
}

resource "google_project_iam_member" "sa-de-secret-version-dev" {
  for_each = toset([
    "serviceAccount:svc-005@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/secretmanager.secretVersionManager"
  member  = each.key
}

resource "google_project_iam_member" "sa-dp-resource-viewer-test" {
  for_each = toset([
    "serviceAccount:svc-068@mock-platform.iam.gserviceaccount.com",
  ])
  project = var.project
  role    = "roles/bigquery.resourceViewer"
  member  = each.key
}