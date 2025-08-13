# Networking
#-----------------------------------------------
resource "google_compute_network" "vpc_gke" {
  name                    = "gke-vpc-network"
  auto_create_subnetworks = false
  description             = "Custom VPC network for GKE cluster"
}

resource "google_compute_subnetwork" "subnet_gke_milano" {
  name          = "gke-subnetwork-milano"
  ip_cidr_range = "10.0.2.0/24"
  region        = "europe-west8"
  network       = google_compute_network.vpc_gke.id
}

# resource "google_compute_subnetwork" "subnet_gke_frankfurt" {
#   name          = "gke-subnetwork-frankfurt"
#   ip_cidr_range = "10.0.3.0/24"
#   region        = "europe-west3"
#   network       = google_compute_network.vpc_gke.id
# }

resource "google_compute_firewall" "fw_allow_ssh_personal" {
  name    = "allow-ssh-from-personal-ip"
  network = google_compute_network.vpc_gke.id

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["62.73.69.202/32"]
}