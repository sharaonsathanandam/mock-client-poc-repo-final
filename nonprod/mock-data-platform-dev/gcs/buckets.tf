# google_storage_bucket.mc-dev-cp:
resource "google_storage_bucket" "mc-dev-cp" {
    name                     = "mc-dev-cp"
	labels = {
		"business_domain" = "de"
    }
    project                  = var.project
    location = "US"
    lifecycle_rule {
		condition {
			age = 7
			matches_storage_class = ["STANDARD"]
		}
		action {
			type = "SetStorageClass"
			storage_class = "ARCHIVE"
		}
	}
}

# google_storage_bucket.mc-ops-archive-dev:
resource "google_storage_bucket" "mc-archive-dev" {
    name                     = "mc-archive-dev"
	labels = {
		"business_domain" = "de"
    }
    project                  = var.project
    location = "US"
    lifecycle_rule {
		condition {
			age = 7
			matches_storage_class = ["STANDARD"]
		}
		action {
			type = "SetStorageClass"
			storage_class = "ARCHIVE"
		}
	}
}

# google_storage_bucket.mc-ops-datafusion-dev:
resource "google_storage_bucket" "mc-ops-datafusion-dev" {
    name                     = "mc-ops-datafusion-dev"
	labels = {
		"business_domain" = "de"
    }
    project                  = var.project
    location = "US"
	lifecycle_rule {
		condition {
			age = 30
		}
		action {
			type = "Delete"
		}
	}
}
