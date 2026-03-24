resource "google_datastream_connection_profile" "destination" {
    display_name          = "BigQuery-dev"
    location              = "us-east4"
    connection_profile_id = "BigQuery-dev"
    project = var.project

    bigquery_profile {}
}