resource "google_composer_environment" "mc-dp-ops-cmpsr-dev-blue" {
  provider = google-beta
  project = var.project
  name    = "mc-dp-ops-cmpsr-dev-blue"
  region  = "us-east4"
  labels  = {}
  config {
    node_count = 3
    node_config {
      ip_allocation_policy {
        use_ip_aliases                = true
        cluster_secondary_range_name  = "dp-dev-de-pods2"
        services_secondary_range_name = "dp-dev-de-service2"
      }
      oauth_scopes = [
        "https://www.googleapis.com/auth/cloud-platform"
      ]
      zone            = "projects/mock-data-platform-dev/zones/us-east4-c"
      machine_type    = "projects/mock-data-platform-dev/zones/us-east4-c/machineTypes/e2-standard-8"
      network         = "projects/mock-network-underlay/global/networks/dataplatform-dev-vpc"
      subnetwork      = "projects/mock-network-underlay/regions/us-east4/subnetworks/dp-dev-de-east4-subnet"
      disk_size_gb    = 100
      service_account = "svc-005@mock-platform.iam.gserviceaccount.com"
    }
    maintenance_window {
      start_time = "2022-02-01T21:00:00Z"
      end_time = "2022-02-02T01:00:00Z"
      recurrence = "FREQ=WEEKLY;BYDAY=TH,FR,SA"
    }
    software_config {
     pypi_packages = {
        "google-cloud-dataplex" : "==0.2.0",
        "google-cloud-datastore" : "==2.1.0",
        "jaydebeapi" : "==1.2.3",
        "paramiko" : "==2.7.2",
      }
      image_version  = "composer-1.17.3-airflow-2.1.2"
      python_version = "3"
    }
  }
}