module "mock_dataset_15" {
  source           = "https://artifacts.example-client.internal/artifactory/mock-terraform-modules/terraform-google-bigquery/terraform-google-bigquery-0.3.tar.gz"
  dataset_id       = "mock_dataset_15"
  project_id       = var.project
  location         = "US"
  access           = concat(var.default_access, jsondecode(file("${path.module}/access/mock_dataset_15/dataset.json")))
  authorized_views = []
}