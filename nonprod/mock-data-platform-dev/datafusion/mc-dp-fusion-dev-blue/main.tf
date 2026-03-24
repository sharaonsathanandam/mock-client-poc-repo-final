module "mc-ops-datafusion-dev" {
  source              = "./assets"
  project             = var.project
  environment         = "dev-blue"
  datafusion_instance = "https://mc-dp-ops-datafusion-dev-blue-mock-data-platform-dev-dot-use4.datafusion.googleusercontent.com/api/"
  pipelines_enabled   = false
  namespaces          = []
  preferences         = []
}