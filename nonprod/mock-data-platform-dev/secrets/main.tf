module "dataeng-dev-secrets" {
  source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//create-empty-secret?ref=create-empty-secret/0.2"
  for_each = toset([
        "secret1",
        "secret2",
        "secret3"
  ])
  secret_id = each.key
  project_id = var.project
  iam_bindings = {
    "roles/secretmanager.secretVersionManager": [
      "group:group-011@example-client.com",
    ],
    "roles/secretmanager.secretAccessor": [
      "group:group-011@example-client.com",
      "serviceAccount:svc-005@mock-platform.iam.gserviceaccount.com",
      "serviceAccount:svc-077@mock-platform.iam.gserviceaccount.com",
      "serviceAccount:svc-108@mock-platform.iam.gserviceaccount.com",
      "serviceAccount:svc-053@mock-platform.iam.gserviceaccount.com",
      "serviceAccount:svc-068@mock-platform.iam.gserviceaccount.com",
    ],
    "roles/secretmanager.secretVersionAdder":[
  	  "group:group-036@example-client.com",
      "serviceAccount:svc-005@mock-platform.iam.gserviceaccount.com",
    ]
  }
}

module "app_key_secret1" {
    source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//create-empty-secret?ref=create-empty-secret/0.2"
    for_each = toset([
        "app_key_secret1"
    ])
    
  secret_id = each.key
  project_id = var.project
  iam_bindings = {
    "roles/secretmanager.secretVersionManager": [
      "group:group-009@example-client.com"
    ],
    "roles/secretmanager.secretAccessor": [
      "group:group-009@example-client.com"
    ],
  }
}

module "edge_app_key_secret1" {
    source = "git::ssh://git@code.example-client.internal:7999/gcpin/mock-infra-automation-modules.git//create-empty-secret?ref=create-empty-secret/0.2"
    for_each = toset([
        "edge_app_key_secret1"
    ])
    
  secret_id = each.key
  project_id = var.project
  iam_bindings = {
    "roles/secretmanager.secretVersionManager": [
      "group:group-009@example-client.com"
    ],
    "roles/secretmanager.secretAccessor": [
      "group:group-009@example-client.com"
    ],
  }
}
