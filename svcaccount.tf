module "svc-account-mc-dp-ops-gcs2mock-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-gcs2mock-dev"
  project_id = var.data-eng-dev-project-id
  additional_roles = [
    "roles/storage.admin",
    "roles/pubsub.subscriber"
  ]
}

module "svc-account-mc-dp-ops-sterling-pubsub-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "svc-mc-dp-ops-sterling-pubsub"
  project_id = var.data-eng-dev-project-id
  additional_roles = [
    "roles/pubsub.publisher",
    "roles/dataflow.worker",
  ]
}

module "svc-account-key-mc-dp-ops-sterling-pubsub-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.svc-account-mc-dp-ops-sterling-pubsub-dev.service_account.account_id
  service_account_email = module.svc-account-mc-dp-ops-sterling-pubsub-dev.service_account.email
  project_id            = var.data-eng-dev-project-id
  group_email_id        = "contact-001@example-client.com"
}

module "svc-account-mc-dp-ops-gcs2mock-test" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-gcs2mock-test"
  project_id = var.data-eng-test-project-id
  additional_roles = [
    "roles/storage.admin",
    "roles/pubsub.subscriber"
  ]
}

module "svc-account-mc-dp-ops-sterling-pubsub-test" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "svc-mc-dp-ops-sterling-pubsub"
  project_id = var.data-eng-test-project-id
  additional_roles = [
    "roles/pubsub.publisher",
    "roles/dataflow.worker"
  ]
}

module "svc-account-key-mc-dp-ops-sterling-pubsub-test" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.svc-account-mc-dp-ops-sterling-pubsub-test.service_account.account_id
  service_account_email = module.svc-account-mc-dp-ops-sterling-pubsub-test.service_account.email
  project_id            = var.data-eng-test-project-id
  group_email_id        = "contact-001@example-client.com"
}

module "svc-account-key-mc-dp-ops-gcs2mock-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.svc-account-mc-dp-ops-gcs2mock-dev.service_account.account_id
  service_account_email = module.svc-account-mc-dp-ops-gcs2mock-dev.service_account.email
  project_id            = var.data-eng-dev-project-id
  group_email_id        = "contact-002@example-client.com"
}

module "svc-account-key-mc-dp-ops-gcs2mock-test" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.svc-account-mc-dp-ops-gcs2mock-test.service_account.account_id
  service_account_email = module.svc-account-mc-dp-ops-gcs2mock-test.service_account.email
  project_id            = var.data-eng-test-project-id
  group_email_id        = "contact-002@example-client.com"
}

module "svc-account-key-mc-dp-ops-dftriggerviacf-sa-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = "100000000003"
  service_account_email = "contact-003@example-client.com"
  project_id            = var.data-eng-dev-project-id
  group_email_id        = "contact-002@example-client.com"
}

module "svc-account-mc-dp-ops-controlm-gcp-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "svc-mc-dp-ops-controlm-gcp-dev"
  project_id = var.data-eng-dev-project-id
  additional_roles = [
    "roles/pubsub.publisher",
    "roles/datafusion.admin",
    "roles/composer.user",
    "roles/compute.networkUser",
    "roles/storage.objectAdmin",
    "roles/pubsub.subscriber",
    "roles/storage.admin"
  ]
}

module "svc-account-key-mc-dp-ops-controlm-gcp-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.svc-account-mc-dp-ops-controlm-gcp-dev.service_account.account_id
  service_account_email = module.svc-account-mc-dp-ops-controlm-gcp-dev.service_account.email
  project_id            = var.data-eng-dev-project-id
  group_email_id        = "contact-002@example-client.com"
}
