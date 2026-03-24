resource "google_pubsub_topic" "mc-dp-ops-exampletopic-dev" {
    name    = "mc-dp-ops-exampletopic-dev"
    project =  var.project
}

resource "google_pubsub_subscription" "mc-dp-ops-examplesub-dev" {
    ack_deadline_seconds       = 60
    message_retention_duration = "604800s"
    name                       = "mc-dp-ops-examplesub-dev"
    project                    =  var.project
    retain_acked_messages      = false
    topic                      = google_pubsub_topic.mc-dp-ops-exampletopic-dev.id

    expiration_policy {
        ttl = "2678400s"
    }
}