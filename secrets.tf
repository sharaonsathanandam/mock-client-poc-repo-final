module "mock-data-platform-dev-secrets" {
  source  = "./nonprod/mock-data-platform-dev/secrets"
  project = "mock-data-platform-dev"
}

module "mock-data-platform-test-secrets" {
  source  = "./nonprod/mock-data-platform-test/secrets"
  project = "mock-data-platform-test"
}
