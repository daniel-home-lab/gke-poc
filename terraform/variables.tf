# Variables
#----------------------------
variable "gcp_project_id" {
  description = "GCP project ID"
  type        = string
}

variable "project_name" {
  description = "Logical name for the project/application"
  type        = string
}

variable "region" {
  description = "Default region for resources"
  type        = string
}

variable "zone" {
  description = "Default zone for resources"
  type        = string
}

variable "node_machine_type" {
  description = "Machine type for GKE node pool"
  type        = string
}
