module "mc-dp-ops-exampletopic-dev-iam" {
  source     = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//pubsub-iam?ref=pubsub-iam/0.1"
  name       = google_pubsub_topic.mc-dp-ops-exampletopic-dev.id
  project_id = var.project
  iam_bindings = { "roles/pubsub.publisher" = [
    "serviceAccount:svc-039@mock-platform.iam.gserviceaccount.com"
  ], "roles/pubsub.editor" = ["user:abc.xyz@company.com"] }
}