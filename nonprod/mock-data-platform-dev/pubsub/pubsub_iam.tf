module "mc-dp-ops-exampletopic-dev-iam" {
  source     = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//pubsub-iam?ref=pubsub-iam/0.1"
  name       = google_pubsub_topic.mc-dp-ops-exampletopic-dev.id
  project_id = var.project
  iam_bindings = {
    "roles/pubsub.publisher" : [
      "serviceAccount:svc-039@mock-platform.iam.gserviceaccount.com"
    ]
  }
}

resource "google_pubsub_topic_iam_member" "pubsub_editor_mc_dp_ops_exampletopic_dev" {
  project  = "mock-data-platform-dev"
  role     = "roles/pubsub.editor"
  topic    = "mc-dp-ops-exampletopic-dev"
  for_each = toset(["user:abc.xyz@company.com"])
  member   = each.value
}

