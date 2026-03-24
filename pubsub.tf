module "mock-data-platform-dev-pubsub" {
  project = "mock-data-platform-dev"
  source = "./nonprod/mock-data-platform-dev/pubsub"
  depends_on = [
    module.mock-data-platform-dev-svc-accounts
  ]
}

module "mock-data-platform-test-pubsub" {
  project = "mock-data-platform-test"
  source = "./nonprod/mock-data-platform-test/pubsub"
  depends_on = [
    module.mock-data-platform-test-svc-accounts
  ]
}
