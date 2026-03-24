
variable "pillar_name" {
  type    = string
  default = "dataeng"
}

variable "credential_path" {
  type    = string
  default = ""
}

variable "org_id" {
  type    = string
  default = "100000000002"
}

variable "root_folder" {
  type    = string
  default = "organizations/100000000002"
}

variable "billing_account" {
  type    = string
  default = "000000-111111-222222"
}

variable "data-eng-dev-project-id" {
  type	  = string
  default = "mock-data-platform-dev"
}

variable "data-eng-test-project-id" {
  type	  = string
  default = "mock-data-platform-test"
}


variable "gke_nonprod_project_id" {
  type    = string
  default = "mock-gke-nonprod-1234"
}