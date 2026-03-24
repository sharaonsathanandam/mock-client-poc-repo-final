module "mock-data-platform-dev-buckets" {
  project = "mock-data-platform-dev"
  source = "./nonprod/mock-data-platform-dev/gcs"
  depends_on = [
    module.mock-data-platform-dev-svc-accounts
  ]
}

module "mock-data-platform-test-buckets" {
  project = "mock-data-platform-test"
  source = "./nonprod/mock-data-platform-test/gcs"
  depends_on = [
    module.mock-data-platform-test-svc-accounts
  ]
}
