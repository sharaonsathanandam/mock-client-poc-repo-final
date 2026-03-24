module "svc-account-mc-dp-ops-gcs2mock-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-gcs2mock-dev"
  project_id = var.data-eng-dev-project-id
  additional_roles = [
    "roles/storage.admin",
    "roles/pubsub.subscriber"
  ]
}

module "svc-account-key-mc-dp-ops-gcs2mock-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.svc-account-mc-dp-ops-gcs2mock-dev.service_account.account_id
  service_account_email = module.svc-account-mc-dp-ops-gcs2mock-dev.service_account.email
  project_id            = var.data-eng-dev-project-id
  group_email_id        = "contact-002@example-client.com"
}