# Terraform Settings
#-----------------------------------------------
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "6.47.0"
    }
  }

  backend "gcs" {
    bucket = "gcs-storage-2025"
    prefix = "terraform/state"
  }
}


# Service Account
#----------------------------------------------
resource "google_service_account" "gke_node_sa" {
  account_id   = "gke-node-service-account"
  display_name = "Service Account for GKE node pool"
}