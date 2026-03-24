module "mock-data-platform-dev-workload-identity" {
  source         = "./nonprod/mock-data-platform-dev/workload-identity"
  gke_project_id = var.gke_nonprod_project_id
}