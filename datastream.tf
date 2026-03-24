module "de-dev-datastream" {
  source = "./nonprod/mock-data-platform-dev/datastream"
  project = "mock-data-platform-dev"
}

module "de-test-datastream" {
  source = "./nonprod/mock-data-platform-test/datastream"
  project = "mock-data-platform-test"
}