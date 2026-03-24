module "mock-data-platform-dev-buckets" {
  project = "mock-data-platform-dev"
  source  = "./nonprod/mock-data-platform-dev/gcs"
  depends_on = [
    module.mock-data-platform-dev-svc-accounts
  ]
}