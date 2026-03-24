##All below modules are for DataFusion Namespaces and Preferences only, since the ##
module "mc-dp-ops-datafusion-dev-green" {
  source  = "./nonprod/mock-data-platform-dev/datafusion/mc-dp-ops-datafusion-dev-green"
  project = "mock-data-platform-dev"
}

/*module "mc-dp-ops-datafusion-dev-blue" {
  source  = "./nonprod/mock-data-platform-dev/datafusion/mc-dp-ops-datafusion-dev-blue"
  project = "mock-data-platform-dev"
}*/

module "de-test-datafusion-ep-v1" {
  source  = "./nonprod/mock-data-platform-test/datafusion/de-test-datafusion-ep-v1"
  project = "mock-data-platform-test"
}

/*module "mc-dp-ops-datafusion-test-green" {
  source  = "./nonprod/mock-data-platform-test/datafusion/mc-dp-ops-datafusion-test-green"
  project = "mock-data-platform-test"
}*/

