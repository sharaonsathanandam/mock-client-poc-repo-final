/*module "mc-dp-ops-cmpsr-dev-blue-composer" {
  source  = "./nonprod/mock-data-platform-dev/composer/mc-dp-ops-cmpsr-dev-blue"
  project = "mock-data-platform-dev"
}*/ 

module "mc-dp-ops-cmpsr-dev-green-composer" {
  source  = "./nonprod/mock-data-platform-dev/composer/mc-dp-ops-cmpsr-dev-green"
  project = "mock-data-platform-dev"
}

module "mc-dp-ops-cmpsr-dev-purple-composer" {
  source  = "./nonprod/mock-data-platform-dev/composer/mc-dp-ops-cmpsr-dev-purple"
  project = "mock-data-platform-dev"
}

/* module "mc-dp-ops-cmpsr-test-green-composer" {
  source  = "./nonprod/mock-data-platform-test/composer/mc-dp-ops-cmpsr-test-green"
  project = "mock-data-platform-test"
} */

/* module "mc-dp-ops-cmpsr-test-blue-composer" {
  source  = "./nonprod/mock-data-platform-test/composer/mc-dp-ops-cmpsr-test-blue"
  project = "mock-data-platform-test"
} */


#DATAOPS-11111
module "mc-dp-ops-cmpsr-test-purple-composer" {
  source  = "./nonprod/mock-data-platform-test/composer/mc-dp-ops-cmpsr-test-purple"
  project = "mock-data-platform-test"
}