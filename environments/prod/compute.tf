resource "google_compute_instance" "dev_vms" {
  for_each = toset(var.dev_vm_names)

  name         = each.value
  machine_type = var.dev_vm_machine_type
  zone         = var.dev_vm_zone
  project      = var.project_id

  depends_on = [module.dev_managenet_subnets]

  boot_disk {
    initialize_params {
      image = "projects/debian-cloud/global/images/family/debian-12"
    }
  }

  network_interface {
    network    = module.dev_managenet_vpc.network_name
    subnetwork = var.dev_subnet_name
  }
}