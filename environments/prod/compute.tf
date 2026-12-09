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
resource "google_compute_instance" "prod_vms" {
  for_each = toset(var.prod_vm_names)

  name         = each.value
  machine_type = var.prod_vm_machine_type
  zone         = var.prod_vm_zone
  project      = var.project_id

  depends_on = [module.prod_managenet_subnets]

  boot_disk {
    initialize_params {
      image = "projects/debian-cloud/global/images/family/debian-12"
    }
  }

  network_interface {
    network    = module.prod_managenet_vpc.network_name
    subnetwork = var.prod_subnet_name
  }
}

resource "google_compute_instance" "on_prem_vms" {
  for_each = toset(var.on_prem_vm_names)

  name         = each.value
  machine_type = var.on_prem_vm_machine_type
  zone         = var.on_prem_vm_zone
  project      = var.project_id

  depends_on = [module.on_prem_subnets]

  boot_disk {
    initialize_params {
      image = "projects/debian-cloud/global/images/family/debian-12"
    }
  }

  network_interface {
    network    = module.on_prem_vpc.network_name
    subnetwork = var.on_prem_subnet_1_name
  }
}

resource "google_compute_instance" "dev_webserver2" {
  name         = var.dev_webserver2_name
  machine_type = var.dev_webserver2_machine_type
  zone         = var.dev_webserver2_zone
  project      = var.project_id
  tags         = var.http_target_tags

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

  metadata_startup_script = <<-EOT
    #!/bin/bash
    apt-get update
    apt-get install apache2 -y
    echo "Hello World from us-east1 dev-webserver2" | tee /var/www/html/index.html
    systemctl restart apache2
  EOT
}
resource "google_compute_instance" "prod_webserver_3" {
  name         = var.prod_webserver_3_name
  machine_type = var.prod_webserver_3_machine_type
  zone         = var.prod_webserver_3_zone
  project      = var.project_id
  tags         = var.prod_http_target_tags

  depends_on = [module.prod_managenet_subnets]

  boot_disk {
    initialize_params {
      image = var.prod_webserver_3_image
    }
  }

  network_interface {
    network    = module.prod_managenet_vpc.network_name
    subnetwork = var.prod_subnet_name
  }

  metadata_startup_script = <<-EOT
    #!/bin/bash
    apt-get update
    apt-get install apache2 -y
    echo "Hello World from us-central1-a prod-webserver-3" | tee /var/www/html/index.html
    systemctl restart apache2
  EOT
}