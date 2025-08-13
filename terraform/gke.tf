# GKE Cluster
#-------------------------------------------------
resource "google_container_cluster" "gke_main" {
  name                     = "${var.project_name}-gke-cluster"
  location                 = var.region
  initial_node_count       = 1
  remove_default_node_pool = true
  network                  = google_compute_network.vpc_gke.self_link
  subnetwork               = google_compute_subnetwork.subnet_gke_milano.self_link
  deletion_protection      = false

  timeouts {
    create = "30m"
    update = "40m"
  }
}

# GKE Node Pool
#-------------------------------------------------
resource "google_container_node_pool" "gke_main_pool" {
  name       = "${var.project_name}-gke-node-pool"
  cluster    = google_container_cluster.gke_main.id
  node_count = 1

  node_config {
    preemptible    = true
    machine_type   = var.node_machine_type
    service_account = google_service_account.gke_node_sa.email

    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]
  }
}
