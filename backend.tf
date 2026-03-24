terraform {
  backend "gcs" {
    bucket      = "mock-dataeng-tfstate-2e54"
    prefix      = "terraform/dataeng/nonprod"
  }
}

data "terraform_remote_state" "network" {
  backend = "gcs"
  config = {
    bucket = "mock-org-terraformstate"
    prefix = "terraform/network/nonprod"
  }
}

data "terraform_remote_state" "org" {
  backend = "gcs"
  config = {
    bucket = "mock-org-terraformstate"
    prefix = "terraform/org/bootstrap"
  }
}