resource "google_service_account_iam_member" "sa-dp-de-default-compute-user-dev" {
  for_each = toset([
    "serviceAccount:svc-087@mock-platform.iam.gserviceaccount.com",
    "serviceAccount:svc-092@mock-platform.iam.gserviceaccount.com",
    "group:group-037@example-client.com",
    "group:group-009@example-client.com"
  ])

  service_account_id = "projects/mock-data-platform-dev/serviceAccounts/contact-008@example-client.com"
  role               = "roles/iam.serviceAccountUser"
  member             = each.key
}

resource "google_service_account_iam_member" "mc-dp-ops-shoprunner-dev" {
  for_each = toset([
    "group:group-010@example-client.com",
  ])

  service_account_id = module.mc-dp-ops-shoprunner-dev.service_account.name
  role               = "roles/iam.serviceAccountUser"
  member             = each.key
}

//resource "google_service_account_iam_member" "mc-dp-ops-cicd-dev" {
//  for_each = toset([
//    "serviceAccount:svc-092@mock-platform.iam.gserviceaccount.com",
//    "group:group-037@example-client.com",
//    "group:group-054@example-client.com",
//    "serviceAccount:svc-026@mock-platform.iam.gserviceaccount.com"
//  ])
//
//  service_account_id = "projects/mock-data-platform-dev/serviceAccounts/contact-009@example-client.com"
//  role               = "roles/iam.serviceAccountUser"
//  member             = each.key
//}

resource "google_service_account_iam_member" "mc-dp-ops-dfcde-dev" {
  for_each = toset([
    "group:group-036@example-client.com",
  ])

  service_account_id = "projects/mock-data-platform-dev/serviceAccounts/svc-093@mock-platform.iam.gserviceaccount.com"
  role               = "roles/iam.serviceAccountUser"
  member             = each.key
}

resource "google_service_account_iam_member" "mc-dp-ops-dmz2de-opex-dev" {
  for_each = toset([
    "group:group-011@example-client.com",
  ])

  service_account_id = "projects/mock-data-platform-dev/serviceAccounts/svc-083@mock-platform.iam.gserviceaccount.com"
  role               = "roles/iam.serviceAccountUser"
  member             = each.key
}

resource "google_service_account_iam_member" "sa-dp-de-appspot-sa-user-dev" {
  for_each = toset([
    "group:group-003@example-client.com"
  ])

  service_account_id = "projects/mock-data-platform-dev/serviceAccounts/contact-009@example-client.com"
  role               = "roles/iam.serviceAccountUser"
  member             = each.key
}