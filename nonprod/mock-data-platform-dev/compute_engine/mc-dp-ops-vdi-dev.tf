/*module "mc-dp-ops-vdi-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//mock-server"

  project_id            = var.project
  friendly_name         = "mc-dp-ops-vdi-dev"
  domain                = "platform.example-client.internal"
  machine_type          = "e2-standard-2"
  zone                  = "us-east4-a"
  environment           = "dev"
  billing               = "bill_dataeng"
  component             = "vdi"
  application           = "vdi"
  description           = "vdi-dev"
  machine_state         = "TERMINATED"
  image                 = "oel-7"
  image_project         = "mock-packer-images"
  network               = "common-vpc"
  subnetwork            = "common-server-subnet-us-east4"
  network_project_id    = "mock-network-underlay"
  app_disk_size         = 50
  app_disk_type         = "pd-ssd"
  service_account_email = "svc-094@mock-platform.iam.gserviceaccount.com"

  delete_protection = false
}
*/