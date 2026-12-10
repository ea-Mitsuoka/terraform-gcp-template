terraform {
  # Upper bound: the last release published before 2026-12-05 (HCSEC-2026-64).
  required_version = ">= 1.5, <= 1.17.3"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.46.1"
    }
  }

  # TEMPLATE: configure your state backend, e.g.
  # backend "gcs" {
  #   bucket = "{{STATE_BUCKET}}"
  #   prefix = "envs/dev"
  # }
}

provider "google" {
  project = var.project_id
  region  = var.region
}
