locals {
  nonprod_network = data.terraform_remote_state.network.outputs.network_nonprod
  nonprod_subnets = concat(
    local.nonprod_network.networks.common.subnets,
    local.nonprod_network.networks.mgmt.subnets,
    local.nonprod_network.networks.tools.subnets
  )
  pillar_iam_mapping  = fileexists("${path.module}/iam-roles.yaml") ? yamldecode(file("${path.module}/iam-roles.yaml")) : null
  pillar_iam_defaults = fileexists("${path.module}/iam-defaults.yaml") ? yamldecode(file("${path.module}/iam-defaults.yaml")) : null
}

module "iam_mapping" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//iam_mapping?ref=iam_mapping/0.1"

  pillar_name  = var.pillar_name
  org_id       = var.org_id
  iam_mapping  = local.pillar_iam_mapping
  iam_defaults = local.pillar_iam_defaults
}

module "mock-data-plex-nonprod" {
  source = "https://artifacts.example-client.internal/artifactory/mock-terraform-modules/mock-project/mock-project-2.1.tar.gz"

  project_name     = "mock-data-plex-nonprod"
  project_id       = "mock-data-plex-nonprod"
  org_id           = var.org_id
  billing_account  = var.billing_account
  credentials_path = var.credential_path
  folder_id        = data.terraform_remote_state.org.outputs.pillars.dataeng.pillar-bootstrap.folders.non-prod.id

  # TODO update to nonprod after nonprod network is created
  shared_vpc = "mock-network-underlay"
  shared_vpc_subnets = [
    for subnet in local.nonprod_subnets :
    subnet.self_link
  ]

  additional_apis = [
    "logging.googleapis.com",
    "monitoring.googleapis.com",
    "dataproc.googleapis.com",
    "pubsub.googleapis.com",
    "bigquery.googleapis.com",
    "storage-api.googleapis.com",
    "storage-component.googleapis.com",
    "dataplex.googleapis.com",
    "serviceusage.googleapis.com",
    "cloudresourcemanager.googleapis.com",
  ]
}

module "mock-analytics-tableau-dev" {
  source = "https://artifacts.example-client.internal/artifactory/mock-terraform-modules/mock-project/mock-project-2.1.tar.gz"

  project_name     = "mock-analytics-tableau-dev"
  project_id       = "mock-analytics-tableau-dev"
  org_id           = var.org_id
  billing_account  = var.billing_account
  credentials_path = var.credential_path
  folder_id        = data.terraform_remote_state.org.outputs.pillars.dataeng.pillar-bootstrap.folders.non-prod.id

  # TODO update to nonprod after nonprod network is created
  shared_vpc = "mock-network-underlay"
  shared_vpc_subnets = [
    for subnet in local.nonprod_subnets :
    subnet.self_link
  ]

  additional_apis = [
    "cloudapis.googleapis.com",
    "cloudresourcemanager.googleapis.com",
    "compute.googleapis.com",
    "iam.googleapis.com",
    "iamcredentials.googleapis.com",
    "logging.googleapis.com",
    "monitoring.googleapis.com",
    "oslogin.googleapis.com",
    "servicemanagement.googleapis.com",
    "serviceusage.googleapis.com",
    "sql-component.googleapis.com",
    "stackdriver.googleapis.com",
    "storage-api.googleapis.com",
    "storage-component.googleapis.com"
  ]
}

# terraform import module.mock-dataeng-checkin-test.module.mock-project.module.project-factory.google_project.main mock-checkin-test
# module "mock-dataeng-checkin-test" {
#   source = "https://artifacts.example-client.internal/artifactory/mock-terraform-modules/mock-project/mock-project-2.1.tar.gz"
#
#   project_name     = "mock-dataeng-checkin-test"
#   project_id       = "mock-checkin-test"
#   org_id           = var.org_id
#   billing_account  = var.billing_account
#   credentials_path = var.credential_path
#   folder_id        = data.terraform_remote_state.org.outputs.pillars.dataeng.pillar-bootstrap.folders.non-prod.id
#
#   # TODO update to nonprod after nonprod network is created
#   shared_vpc         = "mock-network-underlay"
#   shared_vpc_subnets = []
#
#   additional_apis = [
# "bigquery.googleapis.com",
# "bigquery.googleapis.com",
# "bigquerystorage.googleapis.com",
# "cloudapis.googleapis.com",
# "clouddebugger.googleapis.com",
# "cloudfunctions.googleapis.com",
# "cloudresourcemanager.googleapis.com",
# "cloudtrace.googleapis.com",
# "compute.googleapis.com",
# "container.googleapis.com",
# "containerregistry.googleapis.com",
# "dataflow.googleapis.com",
# "datastore.googleapis.com",
# "deploymentmanager.googleapis.com",
# "iam.googleapis.com",
# "iamcredentials.googleapis.com",
# "logging.googleapis.com",
# "monitoring.googleapis.com",
# "oslogin.googleapis.com",
# "pubsub.googleapis.com",
# "replicapool.googleapis.com",
# "replicapoolupdater.googleapis.com",
# "resourceviews.googleapis.com",
# "servicemanagement.googleapis.com",
# "serviceusage.googleapis.com",
# "source.googleapis.com",
# "sql-component.googleapis.com",
# "stackdriver.googleapis.com",
# "storage-api.googleapis.com",
# "storage-component.googleapis.com"
# ]
# }
#

module "mock-external-hub-nonprod" {
  source = "https://artifacts.example-client.internal/artifactory/mock-terraform-modules/mock-project/mock-project-2.1.tar.gz"

  project_name     = "mock-external-hub-nonprod"
  project_id       = "mock-external-hub-nonprod"
  org_id           = var.org_id
  billing_account  = var.billing_account
  credentials_path = var.credential_path
  folder_id        = data.terraform_remote_state.org.outputs.pillars.dataeng.pillar-bootstrap.folders.non-prod.id

  # TODO update to nonprod after nonprod network is created
  shared_vpc = "mock-network-underlay"
  shared_vpc_subnets = [
    for subnet in local.nonprod_subnets :
    subnet.self_link
  ]

  additional_apis = [
    "logging.googleapis.com",
    "monitoring.googleapis.com",
    "bigquery.googleapis.com",
    "analyticshub.googleapis.com",
  ]
}

module "mock-data-platform-dev" {
  source           = "https://artifacts.example-client.internal/artifactory/mock-terraform-modules/mock-project/mock-project-2.1.tar.gz"
  project_name     = "mock-dataeng-common-dev"
  project_id       = var.data-eng-dev-project-id
  org_id           = var.org_id
  billing_account  = var.billing_account
  credentials_path = null
  folder_id        = data.terraform_remote_state.org.outputs.pillars.dataeng.pillar-bootstrap.folders.non-prod.id
  enable_gke       = false
  shared_vpc       = "mock-network-underlay"
  shared_vpc_subnets = [
    for subnet in local.nonprod_subnets :
    subnet.self_link
  ]

  additional_apis = [
    "accesscontextmanager.googleapis.com",
    "aiplatform.googleapis.com",
    "analytics.googleapis.com",
    "analyticsdata.googleapis.com",
    "analyticshub.googleapis.com",
    "apigee.googleapis.com",
    "appenginereporting.googleapis.com",
    "artifactregistry.googleapis.com",
    "automl.googleapis.com",
    "autoscaling.googleapis.com",
    "bigquery.googleapis.com",
    "bigqueryconnection.googleapis.com",
    "bigquerydatapolicy.googleapis.com",
    "bigquerydatatransfer.googleapis.com",
    "bigquerymigration.googleapis.com",
    "bigqueryreservation.googleapis.com",
    "bigquerystorage.googleapis.com",
    "bigtable.googleapis.com",
    "bigtableadmin.googleapis.com",
    "cloudaicompanion.googleapis.com",
    "cloudapis.googleapis.com",
    "cloudbuild.googleapis.com",
    "cloudfunctions.googleapis.com",
    "cloudkms.googleapis.com",
    "cloudprofiler.googleapis.com",
    "cloudresourcemanager.googleapis.com",
    "cloudscheduler.googleapis.com",
    "cloudtrace.googleapis.com",
    "composer.googleapis.com",
    "compute.googleapis.com",
    "container.googleapis.com",
    "containerfilesystem.googleapis.com",
    "containerregistry.googleapis.com",
    "datacatalog.googleapis.com",
    "dataflow.googleapis.com",
    "dataform.googleapis.com",
    "datafusion.googleapis.com",
    "datalineage.googleapis.com",
    "datamigration.googleapis.com",
    "datapipelines.googleapis.com",
    "dataplex.googleapis.com",
    "dataproc.googleapis.com",
    "datastore.googleapis.com",
    "datastream.googleapis.com",
    "datastudio.googleapis.com",
    "deploymentmanager.googleapis.com",
    "dialogflow.googleapis.com",
    "discoveryengine.googleapis.com",
    "dlp.googleapis.com",
    "dns.googleapis.com",
    "docs.googleapis.com",
    "drive.googleapis.com",
    "eventarc.googleapis.com",
    "file.googleapis.com",
    "firebaserules.googleapis.com",
    "firestore.googleapis.com",
    "firestorekeyvisualizer.googleapis.com",
    "geocoding-backend.googleapis.com",
    "gkebackup.googleapis.com",
    "googleads.googleapis.com",
    "iamcredentials.googleapis.com",
    "iap.googleapis.com",
    "language.googleapis.com",
    "logging.googleapis.com",
    "maps-backend.googleapis.com",
    "monitoring.googleapis.com",
    "networkmanagement.googleapis.com",
    "notebooks.googleapis.com",
    "oslogin.googleapis.com",
    "places-backend.googleapis.com",
    "recommender.googleapis.com",
    "replicapool.googleapis.com",
    "replicapoolupdater.googleapis.com",
    "resourceviews.googleapis.com",
    "run.googleapis.com",
    "runtimeconfig.googleapis.com",
    "servicemanagement.googleapis.com",
    "servicenetworking.googleapis.com",
    "serviceusage.googleapis.com",
    "sheets.googleapis.com",
    "sourcerepo.googleapis.com",
    "speech.googleapis.com",
    "sql-component.googleapis.com",
    "sqladmin.googleapis.com",
    "stackdriver.googleapis.com",
    "storage-api.googleapis.com",
    "storage-component.googleapis.com",
    "storagetransfer.googleapis.com",
    "translate.googleapis.com",
    "vision.googleapis.com",
    "visionai.googleapis.com",
    "vpcaccess.googleapis.com",
    "serviceusage.googleapis.com",
    "cloudresourcemanager.googleapis.com",
  ]
}

resource "google_project_service" "mock-netconnect-dataeng-dev-api" {
  project = module.mock-data-platform-dev.mock-project.project_id
  service = "networkconnectivity.googleapis.com"
}

module "mock-data-platform-test" {
  source           = "https://artifacts.example-client.internal/artifactory/mock-terraform-modules/mock-project/mock-project-2.1.tar.gz"
  project_name     = "mock-dataeng-common-test"
  project_id       = var.data-eng-test-project-id
  org_id           = var.org_id
  billing_account  = var.billing_account
  credentials_path = null
  folder_id        = data.terraform_remote_state.org.outputs.pillars.dataeng.pillar-bootstrap.folders.non-prod.id
  enable_gke       = false
  shared_vpc       = "mock-network-underlay"
  shared_vpc_subnets = [
    for subnet in local.nonprod_subnets :
    subnet.self_link
  ]
  additional_apis = [
    "analytics.googleapis.com",
    "analyticshub.googleapis.com",
    "appengine.googleapis.com",
    "appengineflex.googleapis.com",
    "appenginereporting.googleapis.com",
    "artifactregistry.googleapis.com",
    "autoscaling.googleapis.com",
    "bigquery.googleapis.com",
    "bigqueryconnection.googleapis.com",
    "bigquerydatapolicy.googleapis.com",
    "bigquerydatatransfer.googleapis.com",
    "bigqueryreservation.googleapis.com",
    "bigquerystorage.googleapis.com",
    "bigtable.googleapis.com",
    "bigtableadmin.googleapis.com",
    "cloudaicompanion.googleapis.com",
    "cloudapis.googleapis.com",
    "cloudbuild.googleapis.com",
    "cloudfunctions.googleapis.com",
    "cloudresourcemanager.googleapis.com",
    "cloudscheduler.googleapis.com",
    "cloudtrace.googleapis.com",
    "composer.googleapis.com",
    "compute.googleapis.com",
    "container.googleapis.com",
    "containerfilesystem.googleapis.com",
    "containerregistry.googleapis.com",
    "datacatalog.googleapis.com",
    "dataflow.googleapis.com",
    "dataform.googleapis.com",
    "datafusion.googleapis.com",
    "datalineage.googleapis.com",
    "datapipelines.googleapis.com",
    "dataplex.googleapis.com",
    "dataproc.googleapis.com",
    "datastore.googleapis.com",
    "deploymentmanager.googleapis.com",
    "dns.googleapis.com",
    "eventarc.googleapis.com",
    "file.googleapis.com",
    "firebaserules.googleapis.com",
    "firestore.googleapis.com",
    "firestorekeyvisualizer.googleapis.com",
    "gkebackup.googleapis.com",
    "iamcredentials.googleapis.com",
    "iap.googleapis.com",
    "logging.googleapis.com",
    "monitoring.googleapis.com",
    "networkmanagement.googleapis.com",
    "notebooks.googleapis.com",
    "oslogin.googleapis.com",
    "recommender.googleapis.com",
    "redis.googleapis.com",
    "replicapool.googleapis.com",
    "replicapoolupdater.googleapis.com",
    "resourceviews.googleapis.com",
    "run.googleapis.com",
    "servicemanagement.googleapis.com",
    "servicenetworking.googleapis.com",
    "serviceusage.googleapis.com",
    "sourcerepo.googleapis.com",
    "speech.googleapis.com",
    "sql-component.googleapis.com",
    "sqladmin.googleapis.com",
    "stackdriver.googleapis.com",
    "storage-api.googleapis.com",
    "storage-component.googleapis.com",
    "storagetransfer.googleapis.com",
    "translate.googleapis.com",
    "vpcaccess.googleapis.com",
    "gmail.googleapis.com",
    "serviceusage.googleapis.com",
    "cloudresourcemanager.googleapis.com",
  ]
}

resource "google_project_service" "mock-netconnect-dataeng-test-api" {
  project = module.mock-data-platform-test.mock-project.project_id
  service = "networkconnectivity.googleapis.com"
}

module "mock-data-processing-test" {
  source = "https://artifacts.example-client.internal/artifactory/mock-terraform-modules/mock-project/mock-project-2.1.tar.gz"

  project_name     = "mock-data-processing-test"
  project_id       = "mock-data-processing-test"
  org_id           = var.org_id
  billing_account  = var.billing_account
  credentials_path = var.credential_path
  folder_id        = data.terraform_remote_state.org.outputs.pillars.dataeng.pillar-bootstrap.folders.non-prod.id

  # TODO update to nonprod after nonprod network is created
  shared_vpc = "mock-network-underlay"
  shared_vpc_subnets = [
    for subnet in local.nonprod_subnets :
    subnet.self_link
  ]

  additional_apis = [
    "bigquery.googleapis.com",
    "datacatalog.googleapis.com",
    "datalineage.googleapis.com",
    "iamcredentials.googleapis.com",
    "iap.googleapis.com",
    "logging.googleapis.com",
    "monitoring.googleapis.com",
    "serviceusage.googleapis.com",
    "cloudresourcemanager.googleapis.com",
   ]
}