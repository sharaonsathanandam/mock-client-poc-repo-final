data "google_secret_manager_secret_version" "mockbiz-line_secret" {
  secret = "mockbiz-line-secret"
  version = "1"
  project = var.project
} 

data "google_secret_manager_secret_version" "mockbiz-line_ip" {
  secret = "mockbiz-line-ip"
  version = "1"
  project = var.project
} 

resource "google_datastream_connection_profile" "source" {
    display_name          = "Postgresql-biz-line"
    location              = "us-east4"
    connection_profile_id = "Postgresql-biz-line"
    project = var.project

    postgresql_profile {
        hostname = data.google_secret_manager_secret_version.mockbiz-line_ip.secret_data
        port     = 5432
        username = "ukg-pro-wfm-dev-stream"
        password = data.google_secret_manager_secret_version.mockbiz-line_secret.secret_data
        database = "ukg-pro-wfm"
    }

    private_connectivity {
        private_connection = "projects/mock-data-platform-dev/locations/us-east4/privateConnections/dev-datastream"
    }
}