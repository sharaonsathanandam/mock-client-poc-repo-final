terraform {
  required_providers {
    google-beta = {
      source  = "hashicorp/google-beta"
      version = "~> 6.4"
    }
    google = {
      source  = "hashicorp/google"
      version = "~> 6.4"
    }
  }
}

provider "google" {
  region      = "us-east1"
}

provider "google-beta" {
  region      = "us-east1"
}
