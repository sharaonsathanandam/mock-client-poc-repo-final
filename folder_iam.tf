resource "google_folder_iam_member" "gcp_cust_obs_monitoring_view" {
  folder  = "folders/100000000001"
  role    = "roles/monitoring.viewer"
  member  = "group:group-001@example-client.com"
}

resource "google_folder_iam_member" "dataeng_bq_data_viewer" {
  folder  = "folders/100000000001"
  role    = "roles/bigquery.dataViewer"
  member  = "group:group-002@example-client.com"
}