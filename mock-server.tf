module "nonprod-mock-analytics-tableau-dev" {
  source = "./nonprod/mock-analytics-tableau-dev/mock-server"
}

module "nonprod-mock-data-platform-dev" {
  source  = "./nonprod/mock-data-platform-dev/mock-server"
  project = "mock-data-platform-dev"
  depends_on = [
    module.mock-data-platform-dev-svc-accounts
  ]
}