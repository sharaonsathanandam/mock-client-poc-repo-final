module "mock-dataeng-nonprod" {
  source  = "./nonprod"
  folder_id = data.terraform_remote_state.org.outputs.pillars.dataeng.pillar-bootstrap.folders.non-prod.id
}
