# Outputs
#------------------
output "gke_network_name" {
  description = "Name of the VPC network used for GKE"
  value       = google_compute_network.vpc_gke.name
}

output "gke_cluster_endpoint" {
  description = "Endpoint for the GKE cluster API"
  value       = google_container_cluster.gke_main.endpoint
}

output "gke_master_version" {
  description = "Master version of the GKE cluster"
  value       = google_container_cluster.gke_main.master_version
}