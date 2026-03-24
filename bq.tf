module "mock-data-platform-test-bq" {
  source  = "./nonprod/mock-data-platform-test/bq"
  project = "mock-data-platform-test"
}

module "mock-data-platform-dev-bq" {
  source  = "./nonprod/mock-data-platform-dev/bq"
  project = "mock-data-platform-dev"
}

module "mock-data-plex-nonprod-bq" {
  source  = "./nonprod/mock-data-plex-nonprod/bq"
  project = "mock-data-plex-nonprod"
}

module "mock-data-processing-test-bq" {
  source  = "./nonprod/mock-data-processing-test/bq"
  project = "mock-data-processing-test"
}