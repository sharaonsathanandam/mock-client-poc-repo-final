module "org-policy-enforceServiceAccountActAsCheck-nonprod" {
  for_each = toset([
    "dataproc.enforceComputeDefaultServiceAccountCheck"
  ])

  source  = "terraform-google-modules/org-policy/google"
  version = "~> 7.0.0"

  constraint  = each.key
  policy_type = "boolean"
  policy_for  = "folder"
  folder_id   = var.folder_id
  enforce     = true
}

module "org-policy_compute-vmExternalIpAccess" {
  source  = "terraform-google-modules/org-policy/google"
  version = "~> 7.0.0"

  constraint      = "constraints/compute.vmExternalIpAccess"
  policy_type     = "list"
  policy_for      = "folder"
  folder_id       = var.folder_id
  enforce         = true
}