resource "google_compute_router" "main" {
  name        = local.google_compute_router.name
  description = local.google_compute_router.description

  network = google_compute_network.main.name
  project = google_compute_network.main.project
  region  = google_compute_subnetwork.private.region
}

resource "google_compute_router_nat" "main" {
  name                               = local.google_compute_router_nat.name
  nat_ip_allocate_option             = local.google_compute_router_nat.nat_ip_allocate_option
  source_subnetwork_ip_ranges_to_nat = local.google_compute_router_nat.source_subnetwork_ip_ranges_to_nat

  router  = google_compute_router.main.name
  project = google_compute_network.main.project
  region  = google_compute_subnetwork.private.region

  subnetwork {
    name                    = google_compute_subnetwork.private.name
    source_ip_ranges_to_nat = local.google_compute_router_nat.subnetwork.source_ip_ranges_to_nat
  }

  log_config {
    enable = var.google_compute_subnetwork__log_config != null ? true : false
    filter = local.google_compute_router_nat.log_config.filter
  }
}
