module "svc-account-svc-cloud-function-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "svc-cloud-function-dev"
  project_id       = var.project
  additional_roles = ["roles/compute.networkUser", "roles/editor", "roles/storage.admin"]
}

module "svc-account-aig-gcs-upload" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "aig-gcs-upload"
  project_id       = var.project
  additional_roles = ["roles/storage.objectCreator"]
}

module "svc-account-test-teradata-connection" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "test-teradata-connection"
  project_id = var.project

}

module "svc-account-hypmrc-bigquery-upload-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "hypmrc-bigquery-upload-dev"
  project_id       = var.project
  additional_roles = ["roles/bigquery.jobUser"]
}

module "svc-account-dataflow-dev-83" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "dataflow-dev-83"
  project_id       = var.project
  additional_roles = ["roles/compute.instanceAdmin.v1", "roles/compute.networkUser", "roles/dataflow.admin", "roles/dataflow.developer", "roles/dataflow.serviceAgent", "roles/dataflow.viewer", "roles/dataflow.worker"]
}

module "svc-account-gke-deploy-badtiak" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "gke-deploy-badtiak"
  project_id       = var.project
  additional_roles = ["roles/appengine.appAdmin", "roles/compute.instanceAdmin.v1", "roles/compute.networkUser", "roles/container.admin", "roles/container.clusterAdmin", "roles/container.serviceAgent", "roles/editor", "roles/iam.securityAdmin", "roles/logging.logWriter", "roles/storage.admin", "roles/storage.objectAdmin"]
}

module "svc-account-localairflowtestsvcacc" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "localairflowtestsvcacc"
  project_id       = var.project
  additional_roles = ["roles/bigquery.admin", "roles/bigquery.dataEditor", "roles/bigquery.dataOwner", "roles/bigquery.dataViewer", "roles/bigquery.jobUser", "roles/bigquery.metadataViewer", "roles/bigquery.readSessionUser", "roles/bigquery.user", "roles/composer.admin", "roles/composer.environmentAndStorageObjectAdmin", "roles/composer.environmentAndStorageObjectViewer", "roles/composer.user", "roles/composer.worker"]
}

module "svc-account-mc-dp-ops-dftriggerviacf-sa-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-dftriggerviacf-sa-dev"
  project_id = var.project

}

module "svc-account-dag-trigger" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "dag-trigger"
  project_id       = var.project
  additional_roles = ["roles/composer.user", "roles/iam.serviceAccountActor", "roles/iam.serviceAccountTokenCreator", "projects/mock-data-platform-dev/roles/ComposerGcloudAccess", "roles/composer.ServiceAgentV2Ext", "roles/composer.worker"]
}

module "svc-account-dag-trigger-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.svc-account-dag-trigger.service_account.account_id
  service_account_email = module.svc-account-dag-trigger.service_account.email
  project_id            = var.project
  group_email_id        = "contact-010@example-client.com"
}

module "svc-account-test-svc-acc" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "test-svc-acc"
  project_id       = var.project
  additional_roles = ["roles/bigquery.dataViewer"]
}

module "svc-account-dev-gke-srv-192" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "dev-gke-srv-192"
  project_id       = var.project
  additional_roles = ["roles/compute.networkUser", "roles/container.clusterAdmin"]
}

module "svc-account-sterling-pubsub-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "sterling-pubsub-dev"
  project_id       = var.project
  additional_roles = ["roles/pubsub.publisher"]
}

module "svc-account-test-automation-project-owner" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "test-automation-project-owner"
  project_id       = var.project
  additional_roles = ["roles/bigquery.dataEditor", "roles/bigquery.dataViewer", "roles/bigquery.jobUser", "roles/composer.user", "roles/datafusion.admin", "roles/datafusion.runner", "roles/pubsub.editor", "roles/storage.objectViewer"]
}

module "svc-account-terraform" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "terraform"
  project_id       = var.project
  additional_roles = ["roles/compute.admin", "roles/compute.networkUser", "roles/editor"]
}

module "svc-account-query-user-test" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "query-user-test"
  project_id       = var.project
  additional_roles = ["roles/bigquery.jobUser", "roles/bigquery.user"]
}

module "svc-account-mc-dp-ops-dataproc-sa-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "mc-dp-ops-dataproc-sa-dev"
  project_id       = var.project
  additional_roles = ["roles/dataproc.worker"]
}

module "svc-account-op324-composer" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "op324-composer"
  project_id       = var.project
  additional_roles = ["projects/mock-data-platform-dev/roles/gcloud_composer_user", "roles/bigquery.dataOwner", "roles/bigquery.jobUser", "roles/bigquery.user", "roles/composer.environmentAndStorageObjectViewer", "roles/composer.user", "roles/compute.networkUser", "roles/container.hostServiceAgentUser", "roles/dataproc.serviceAgent"]
}

module "svc-account-mc-dp-ops-collibra-sa-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "mc-dp-ops-collibra-sa-dev"
  project_id       = var.project
  additional_roles = ["roles/datacatalog.viewer"]
}

#managed by svcaccount.tf
#module "svc-account-svc-mc-dp-ops-sterling-pubsub" {
#  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"
#
#  name = "svc-mc-dp-ops-sterling-pubsub"
#  project_id = var.project
#  additional_roles = ["roles/pubsub.publisher"]
#}

#managed in svcaccount.tf
#module "svc-account-mc-dp-ops-gcs2mock-dev" {
#  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"
#
#  name = "mc-dp-ops-gcs2mock-dev"
#  project_id = var.project
#  additional_roles = ["roles/pubsub.subscriber","roles/storage.admin"]
#}

module "svc-account-svc-de-onprem-exporter-gcs-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "svc-de-onprem-exporter-gcs-dev"
  project_id       = var.project
  additional_roles = ["roles/storage.objectAdmin"]
}

module "svc-account-mock-data-platform-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "mock-data-platform-dev"
  project_id       = var.project
  additional_roles = ["roles/cloudscheduler.admin", "roles/dataproc.admin", "roles/dataproc.editor", "roles/dataproc.worker", "roles/editor", "roles/iam.serviceAccountTokenCreator", "roles/iap.admin", "roles/iap.httpsResourceAccessor", "roles/secretmanager.secretAccessor"]
}

module "svc-account-mock-data-platform-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.svc-account-mock-data-platform-dev.service_account.account_id
  service_account_email = module.svc-account-mock-data-platform-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-010@example-client.com"
}

module "svc-account-kumarbekoy-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "kumarbekoy-dev"
  project_id       = var.project
  additional_roles = ["roles/bigquery.jobUser", "roles/bigquery.user", "roles/composer.user", "roles/storage.objectViewer"]
}

module "svc-account-dev-gke-srv" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "dev-gke-srv"
  project_id = var.project

}

module "svc-account-mc-dp-ops-composer-sa-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-composer-sa-dev"
  project_id = var.project
  additional_roles = ["roles/bigquery.jobUser", "roles/composer.worker",
    "roles/bigquery.dataEditor", "roles/bigquery.jobUser", "roles/datafusion.admin",
    "roles/dataproc.editor", "roles/iam.serviceAccountUser",
    "roles/storage.objectAdmin", "roles/storagetransfer.admin",
    "roles/cloudkms.cryptoKeyEncrypterDecrypter",
    "roles/compute.instanceAdmin", "roles/logging.viewer"
  ]
}

module "svc-account-corecompete-bigquery-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "corecompete-bigquery-dev"
  project_id       = var.project
  additional_roles = ["roles/bigquery.jobUser"]
}

module "svc-account-dataflow-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "dataflow-dev"
  project_id = var.project

}

module "svc-account-test-data-eng" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "test-data-eng"
  project_id       = var.project
  additional_roles = ["roles/bigquery.admin", "roles/bigquery.dataEditor", "roles/bigquery.dataOwner", "roles/bigquery.dataViewer", "roles/bigquery.jobUser", "roles/bigquery.metadataViewer", "roles/bigquery.readSessionUser", "roles/bigquery.user"]
}

module "svc-account-data-fusion-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name             = "mc-dp-ops-datafusion-dev"
  project_id       = var.project
  additional_roles = [
    "roles/bigquery.dataViewer",
    "roles/bigquery.jobUser",
    "roles/cloudtranslate.admin",
    "roles/composer.admin",
    "roles/container.admin",
    "roles/dataflow.admin",
    "roles/datafusion.admin",
    "roles/dataproc.admin",
    "roles/logging.admin",
    "roles/monitoring.admin",
    "roles/pubsub.admin",
    "roles/stackdriver.resourceMetadata.writer",
    "roles/storage.admin",
  ]
}

module "mc-dp-ops-shoprunner-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-shoprunner-dev"
  project_id = var.project
  additional_roles = [
    "roles/dataflow.worker",
  ]
}

module "mc-dp-ops-atgorder-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-atgorder-dev"
  project_id = var.project
  additional_roles = [
    "roles/bigquery.dataEditor",
    "roles/bigquery.jobUser",
    "roles/bigquery.user",
    "roles/dataflow.worker",
    "roles/compute.networkUser",
    "roles/storage.objectAdmin",
  ]
}

module "mc-dp-ops-atgorder-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.mc-dp-ops-atgorder-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-atgorder-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-002@example-client.com"
}

module "mc-dp-ops-dmz2de-opex-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-dmz2de-opex-dev"
  project_id = var.project
  additional_roles = [
    "roles/composer.user",
  ]
}

module "mc-dp-ops-compute-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-compute-dev"
  project_id = var.project
  additional_roles = [
    "roles/compute.instanceAdmin",
  ]
}

module "mc-dp-ops-xignite-currency-exchange-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-xignite-exch-dev"
  project_id = var.project
  additional_roles = [
  ]
}

module "mc-dp-ops-xignite-currency-exchange-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.mc-dp-ops-xignite-currency-exchange-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-xignite-currency-exchange-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-002@example-client.com"
}

module "mc-dp-ops-data-exch-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-data-exch-dev"
  project_id = var.project
  additional_roles = [
    "roles/storage.admin",
  ]
}

module "mc-dp-ops-data-exch-dev-sa-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.mc-dp-ops-data-exch-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-data-exch-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-002@example-client.com"
}

module "mc-dp-ops-do12597-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cicd-dev"
  project_id = var.project
  additional_roles = [
    "roles/datafusion.admin",
    "roles/composer.user",
    "roles/storage.objectAdmin",
    "roles/cloudfunctions.developer",
    "roles/dataflow.admin",
    "roles/bigquery.admin",
    "roles/iam.serviceAccountUser",
  ]
}

module "mc-dp-ops-do12597-dev-sa-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.mc-dp-ops-do12597-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-do12597-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-010@example-client.com"
}

module "mc-dp-ops-dataflow-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-dataflow-dev"
  project_id = var.project
  additional_roles = ["roles/dataflow.worker"
  ]
}

module "mc-dp-ops-td-migration-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account"

  name       = "mc-dp-ops-td-migration-dev"
  project_id = var.project
  additional_roles = [
  ]
}

module "mc-dp-ops-atgreconcile-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-atgreconcile-dev"
  project_id = var.project
  additional_roles = [
    "roles/bigquery.dataEditor",
    "roles/dataflow.worker"
  ]
}

module "mc-dp-ops-atgreconcile-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.mc-dp-ops-atgreconcile-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-atgreconcile-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-002@example-client.com"
}

module "mc-dp-ops-test-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-test-dev"
  project_id = var.project
  additional_roles = ["roles/bigquery.dataEditor",
    "roles/bigquery.dataViewer",
    "roles/bigquery.jobUser",
    "roles/composer.user",
    "roles/datafusion.admin",
    "roles/datafusion.runner",
    "roles/pubsub.editor",
    "roles/storage.objectViewer",
  ]
}

module "mc-dp-ops-test-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.mc-dp-ops-test-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-test-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-010@example-client.com"
}

module "svc-mc-dp-ops-dataplex-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-dataplex-dev"
  project_id = var.project
  additional_roles = ["roles/bigquery.user",
    "roles/dataplex.developer",
    "roles/dataplex.metadataReader",
    "roles/metastore.metadataViewer", 
    "roles/dataproc.worker", 
    "roles/serviceusage.serviceUsageConsumer",
    "roles/bigquery.dataEditor",
    "roles/compute.networkUser",
    "roles/compute.instanceAdmin.v1",
    "roles/dataproc.editor",
  ]
}

module "mc-dp-ops-ctrlmgcp-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-ctrlmgcp-dev"
  project_id = var.project
  additional_roles = [
    "roles/storage.objectViewer",
  ]
}

module "mc-dp-ops-ctrlmgcp-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.mc-dp-ops-ctrlmgcp-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-ctrlmgcp-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-002@example-client.com"
}

module "mc-dp-ops-dmz2de-airt-nonprod" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-dmz2de-airt-nonprod"
  project_id = var.project
  additional_roles = [
    "roles/datastore.user",
    "roles/composer.user",
  ]
}

module "mc-dp-ops-loyalty-mysql-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-loyalty-mysql-dev"
  project_id = var.project
  additional_roles = [
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-loyalty-mysql-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.mc-dp-ops-loyalty-mysql-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-loyalty-mysql-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-002@example-client.com"
}

module "mc-dp-ops-dfcde-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-dfcde-dev"
  project_id = var.project
  additional_roles = [
      "roles/storage.objectAdmin",
      "roles/dataflow.admin",
      "roles/bigquery.admin",
      "roles/pubsub.editor",
      "roles/dataflow.worker",
  ]
}

module "svc-account-mc-dp-ops-ccp-cta-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-ccp-cta-nonprod"
  project_id = var.project
}

module "mc-dp-ops-custcsr-db-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-custcsr-db-dev"
  project_id = var.project
  additional_roles = [
    
    ]
}

module "mc-dp-ops-composer-sa-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.svc-account-mc-dp-ops-composer-sa-dev.service_account.account_id
  service_account_email = module.svc-account-mc-dp-ops-composer-sa-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-002@example-client.com"
}

module "mc-dp-ops-examples-cf-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-examples-cf-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-mock2neustar-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-mock2neustar-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-mockloy-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-mockloy-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-cicd-demo-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cicd-demo-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-cicd-dm-islndpprg-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cicd-dm-islndpprg-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-cmpr-trg-mtng-ups-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cmpr-trg-mtng-ups-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-cmpr-trg-voc-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cmpr-trg-voc-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-prcl-dag-trg-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-prcl-dag-trg-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-dag-runs-clltr-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-dag-runs-clltr-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-test-cmpr-trg-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-test-cmpr-trg-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-test-nishanth-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-test-nishanth-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-test-trg-dag-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-test-trg-dag-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-cicd-dm-chthtrl-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cicd-dm-chthtrl-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-mddf-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-mddf-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-cf-pb-mtd-cllr-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cf-pb-mtd-cllr-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-opex-lbr-planning-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-opex-lbr-planning-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-opex2mock-dg-trg-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-opex2mock-dg-trg-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-arch-cp-to-trt-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-arch-cp-to-trt-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-cmpr-trg-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cmpr-trg-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-cmpr-trg-airflow2-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cmpr-trg-airflow2-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-cmpr-trg-cnst-ups-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cmpr-trg-cnst-ups-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-cmpr-trg-rdt-dgs-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cmpr-trg-rdt-dgs-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-cmpr-trg-flsn-dgs-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cmpr-trg-flsn-dgs-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-cmpr-trg-inbd-dgs-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cmpr-trg-inbd-dgs-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "mc-dp-ops-cmpr-trg-strfnc-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cmpr-trg-strfnc-dev"
  project_id = var.project
  additional_roles = [
    "roles/pubsub.editor",
    "roles/datastore.user",
    "roles/storage.objectAdmin",
    "roles/bigquery.user",
    ]
}

module "cf-sa-opex-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "cf-opex"
  project_id = var.project
  additional_roles = [
    "roles/composer.user",
    "roles/datastore.user",
    ]
}

module "cf-sa-airt-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "cf-airt"
  project_id = var.project
  additional_roles = [
    "roles/composer.user",
    "roles/datastore.user",
    ]
}

module "sa-mc-dp-ops-cde2pref-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-cde2pref-dev"
  project_id = var.project
  additional_roles = [
    ]
}

module "sa-mc-dp-ops-cde2pref-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.sa-mc-dp-ops-cde2pref-dev.service_account.account_id
  service_account_email = module.sa-mc-dp-ops-cde2pref-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-011@example-client.com"
}

module "mc-dp-ops-riskprofile-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"
  name       = "mc-dp-ops-riskprofile-dev"
  project_id = var.project
  additional_roles = [
    ]
}

module "sa-mc-dp-ops-riskprofile-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"
  name                  = module.mc-dp-ops-riskprofile-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-riskprofile-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-002@example-client.com"
}

module "mc-dp-ops-dbtcore-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"
  name       = "mc-dp-ops-dbtcore-dev"
  project_id = var.project
  additional_roles = ["roles/bigquery.admin"]
}

module "sa-mc-dp-ops-dbtcore-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"
  name                  = module.mc-dp-ops-dbtcore-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-dbtcore-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-011@example-client.com"
}

module "mc-dp-ops-bqinfo-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"
  name       = "mc-dp-ops-bqinfo-dev"
  project_id = var.project
  additional_roles = [
    ]
}

module "sa-mc-dp-ops-bqinfo-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"
  name                  = module.mc-dp-ops-bqinfo-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-bqinfo-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-011@example-client.com"
}

module "mc-dp-ops-loyalty-pubsub-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"
  name       = "mc-dp-ops-loyalty-pubsub-dev"
  project_id = var.project
  additional_roles = [
    ]
}

module "sa-mc-dp-ops-loyalty-pubsub-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"
  name                  = module.mc-dp-ops-loyalty-pubsub-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-loyalty-pubsub-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-011@example-client.com"
}

module "mc-dp-ops-custgnm-df-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"
  name       = "mc-dp-ops-custgnm-df-dev"
  project_id = var.project
  additional_roles = [
  ]
}

module "sa-mc-dp-ops-custgnm-df-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"
  name                  = module.mc-dp-ops-custgnm-df-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-custgnm-df-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-011@example-client.com"
}

module "mc-dp-ops-custgnm-cmpsr-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"
  name       = "mc-dp-ops-custgnm-cmpsr-dev"
  project_id = var.project
  additional_roles = [
    ]
}

module "sa-mc-dp-ops-custgnm-cmpsr-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"
  name                  = module.mc-dp-ops-custgnm-cmpsr-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-custgnm-cmpsr-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-011@example-client.com"
}

module "ctrlmgcp-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "ctrlmgcp-dev"
  project_id = var.project
  additional_roles = [
    "roles/storage.objectViewer",
  ]
}

module "ctrlmgcp-dev-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.ctrlmgcp-dev.service_account.account_id
  service_account_email = module.ctrlmgcp-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-002@example-client.com"
}

module "cf-locatr-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"
  name       = "cf-locatr-dev"
  project_id = var.project
  additional_roles = [
    "organizations/100000000002/roles/storageBrowser",
    "roles/composer.user",
  ]
}

module "cf-radar-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"
  name       = "cf-radar-dev"
  project_id = var.project
  additional_roles = [
    "organizations/100000000002/roles/storageBrowser",
    "roles/composer.user",
  ]
}

module "mc-dp-ops-pss-cicd-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-pss-cicd-dev"
  project_id = var.project
  additional_roles = [
    "organizations/100000000002/roles/storageBrowser",
    "roles/composer.user",
    "roles/bigquery.dataViewer",
    "roles/bigquery.jobUser",
  ]
}

module "mc-dp-ops-pss-cicd-dev-sa-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.mc-dp-ops-pss-cicd-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-pss-cicd-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-011@example-client.com"
}

module "mc-dp-ops-invcmp-cicd-dev" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account?ref=service-account/0.1"

  name       = "mc-dp-ops-invcmp-cicd-dev"
  project_id = var.project
  additional_roles = [
    "organizations/100000000002/roles/storageBrowser",
    "roles/composer.user",
    "roles/bigquery.dataViewer",
    "roles/bigquery.jobUser",
  ]
}

module "mc-dp-ops-invcmp-dev-sa-key" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//service-account-key?ref=service-account-key/0.4"

  name                  = module.mc-dp-ops-invcmp-cicd-dev.service_account.account_id
  service_account_email = module.mc-dp-ops-invcmp-cicd-dev.service_account.email
  project_id            = var.project
  group_email_id        = "contact-011@example-client.com"
}