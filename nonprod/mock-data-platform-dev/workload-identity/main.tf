module "genai-jire-ser-dev-sa" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//gke-service-account"

  name       = "genai-jire-ser-dev"
  project_id = var.gke_project_id
  namespace  = "genai-jira-service-dev"
}

module "genabs-dev-sa" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//gke-service-account"

  name       = "genabs-dev"
  project_id = var.gke_project_id
  namespace  = "genai-airflow-bitbucket-service-dev"
}

module "genai-bq-ser-dev-sa" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//gke-service-account"

  name       = "genai-bq-ser-dev"
  project_id = var.gke_project_id
  namespace  = "genai-bigquery-service-dev"
}


module "genai-dp-sh-app-dev-sa" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//gke-service-account"

  name       = "genai-dp-sh-app-dev"
  project_id = var.gke_project_id
  namespace  = "genai-services-dev"
}

module "amazon-carrier-integration-sit-sa" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//gke-service-account"

  name       = "amazon-carrier-serv"
  project_id = var.gke_project_id
  namespace  = "amazon-carrier-integ-sit"
}
