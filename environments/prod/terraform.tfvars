
project_id = "gcp-networking-489914"

# Development VPC (us-east1)
dev_network_name         = "dev-managenet"
dev_region               = "us-east1"
dev_subnet_name          = "dev-primary-subnet"
dev_subnet_ip_cidr_range = "10.10.1.0/24"
dev_subnet_description   = "Description of the development subnet"

# Production VPC (us-central1)
prod_network_name         = "prod-managenet"
prod_region               = "us-central1"
prod_subnet_name          = "prod-primary-subnet"
prod_subnet_ip_cidr_range = "10.20.1.0/24"
prod_subnet_description   = "Primary subnet for prod-managenet in us-central1"

# Simulated On-Premises VPC (us-central1)
on_prem_network_name           = "on-prem-vpc"
on_prem_subnet_1_region        = "us-central1"
on_prem_subnet_1_name          = "on-prem-primary-subnet"
on_prem_subnet_1_ip_cidr_range = "192.168.10.0/24"
on_prem_subnet_1_description   = "Primary subnet for simulated on-premises network"
on_prem_internal_source_ranges = ["192.168.0.0/16"]
on_prem_iap_ssh_source_ranges  = ["35.235.240.0/20"]
on_prem_icmp_source_ranges     = ["0.0.0.0/0"]

# Firewall settings for dev-managenet
iap_ssh_source_ranges = ["35.235.240.0/20"]
icmp_source_ranges    = ["0.0.0.0/0"]
http_source_ranges    = ["0.0.0.0/0"]
http_target_tags      = ["http-server"]
http_ports            = ["80", "443"]

# Firewall settings for prod-managenet
prod_iap_ssh_source_ranges = ["35.235.240.0/20"]
prod_icmp_source_ranges    = ["0.0.0.0/0"]
prod_http_source_ranges    = ["0.0.0.0/0"]
prod_http_target_tags      = ["http-server"]
prod_http_ports            = ["80", "443"]

# Development Multiple VMs sharing the same settings
dev_vm_names        = ["dev-vm-1", "dev-vm-2"]
dev_vm_machine_type = "e2-micro"
dev_vm_zone         = "us-east1-b"

# Production Multiple VMs sharing the same settings
prod_vm_names        = ["prod-vm-1"]
prod_vm_machine_type = "e2-micro"
prod_vm_zone         = "us-central1-a"

# Simulated On-Premises VMs
on_prem_vm_names        = ["on-prem-vm-1"]
on_prem_vm_machine_type = "e2-micro"
on_prem_vm_zone         = "us-central1-a"

# Development Apache Web Server (dev-webserver2)
#dev_webserver2_name  = "dev-webserver2"
#dev_webserver2_image = "projects/debian-cloud/global/images/family/debian-12"

# Development Apache Web Server (dev-webserver2)
dev_webserver2_name         = "dev-webserver2"
dev_webserver2_machine_type = "e2-micro"
dev_webserver2_zone         = "us-east1-b"
dev_webserver2_image        = "projects/debian-cloud/global/images/family/debian-12"


# Production Apache Web Server (prod-webserver-3)
prod_webserver_3_name         = "prod-webserver-3"
prod_webserver_3_machine_type = "e2-micro"
prod_webserver_3_zone         = "us-central1-a"
prod_webserver_3_image        = "projects/debian-cloud/global/images/family/debian-12"

# Cloud Router & Cloud NAT toggle for dev-managenet (us-east1)
enable_dev_nat      = false
dev_nat_router_name = "dev-nat-router"
dev_nat_name        = "dev-nat-gw"

# Cloud Router & Cloud NAT toggle for prod-managenet (us-central1)
enable_prod_nat      = false
prod_nat_router_name = "prod-nat-router"
prod_nat_name        = "prod-nat-gw"

# VPC Peering toggle between dev-managenet and prod-managenet
enable_vpc_peering = false
vpc_peering_prefix = "peer"
