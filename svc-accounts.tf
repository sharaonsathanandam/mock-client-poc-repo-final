module "mock-data-platform-dev-svc-accounts" {
  source  = "./nonprod/mock-data-platform-dev/iam"
  project = "mock-data-platform-dev"
}

module "mock-data-platform-test-svc-accounts" {
  source  = "./nonprod/mock-data-platform-test/iam"
  project = "mock-data-platform-test"
}

module "mock-analytics-tableau-dev-svc-accounts" {
  source  = "./nonprod/mock-analytics-tableau-dev/iam"
  project = "mock-analytics-tableau-dev"
}

module "mc-dp-ops-dataplex-nonprod-svc-accounts" {
  source  = "./nonprod/mock-data-plex-nonprod/iam"
  project = module.mock-data-plex-nonprod.mock-project.project_id
}

module "mock-dataeng-stkdrvr-npr-svc-accounts" {
  source  = "./nonprod/mock-dataeng-stkdrvr-npr/iam"
  project = "mock-dataeng-stkdrvr-npr-4783"
}

module "mock-data-processing-test-svc-accounts" {
  source  = "./nonprod/mock-data-processing-test/iam"
  project = "mock-data-processing-test"
}