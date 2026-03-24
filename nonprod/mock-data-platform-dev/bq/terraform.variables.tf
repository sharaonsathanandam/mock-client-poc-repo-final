variable "project" {
  type    = string
  default = ""
}

variable "default_access" {
  description = "project default access"
  type        = any

  # At least one owner access is required.
  default = [ {
    special_group = "projectOwners"
    role          = "OWNER"
    },
    {
      special_group = "projectReaders"
      role          = "READER"
    },
    {
      special_group = "projectWriters"
      role          = "WRITER"
  } ]
}

variable "deletion_protection" {
  type    = bool
  default = false
}

variable "storage_billing_model" {
  description = "Billing model for BigQuery storage (LOGICAL or PHYSICAL)"
  type        = string
  default     = "LOGICAL"
}