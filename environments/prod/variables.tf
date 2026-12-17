variable "project_id" {
  description = "Target Google Cloud project ID"
  type        = string
}
variable "dev_network_name" {
  type        = string
  description = "Name of the development VPC network"

}
variable "dev_region" {
  description = "GCP region for the development subnet"
  type        = string
}

variable "dev_subnet_name" {
  description = "Name of the development subnet"
  type        = string
}

variable "dev_subnet_ip_cidr_range" {
  description = "Primary IPv4 CIDR range of the development subnet"
  type        = string
}

variable "dev_subnet_description" {
  description = "Description of the development subnet"
  type        = string
}

variable "dev_vm_names" {
  description = "List of test VM names to create in dev-managenet"
  type        = list(string)
}

variable "dev_vm_machine_type" {
  description = "Machine type for dev test VMs"
  type        = string
}

variable "dev_vm_zone" {
  description = "Zone for dev test VMs"
  type        = string
}


variable "prod_network_name" {
  description = "Name of the production VPC network"
  type        = string
}

variable "prod_region" {
  description = "GCP region for the production subnet"
  type        = string
}

variable "prod_subnet_name" {
  description = "Name of the production primary subnet"
  type        = string
}

variable "prod_subnet_ip_cidr_range" {
  description = "Primary IPv4 CIDR range of the production subnet"
  type        = string
}

variable "prod_subnet_description" {
  description = "Description of the production subnet"
  type        = string
}

variable "prod_vm_names" {
  description = "List of test VM names to create in prod-managenet"
  type        = list(string)
}

variable "prod_vm_machine_type" {
  description = "Machine type for dev test VMs"
  type        = string
}

variable "prod_vm_zone" {
  description = "Zone for dev test VMs"
  type        = string
}
variable "on_prem_network_name" {
  description = "Name of the simulated on-premises VPC network"
  type        = string
}

variable "on_prem_subnet_1_region" {
  description = "GCP region for the on-premises subnet"
  type        = string
}

variable "on_prem_subnet_1_name" {
  description = "Name of the on-premises primary subnet"
  type        = string
}

variable "on_prem_subnet_1_ip_cidr_range" {
  description = "Primary IPv4 CIDR range of the on-premises subnet"
  type        = string
}

variable "on_prem_subnet_1_description" {
  description = "Description of the on-premises primary subnet"
  type        = string
}

variable "on_prem_internal_source_ranges" {
  description = "Source CIDR ranges allowed for internal tcp, udp, and icmp traffic on on-prem-vpc"
  type        = list(string)
}

variable "on_prem_iap_ssh_source_ranges" {
  description = "Source CIDR ranges allowed to SSH into on-prem-vpc via IAP"
  type        = list(string)
}

variable "on_prem_icmp_source_ranges" {
  description = "Source CIDR ranges allowed to send ICMP traffic to on-prem-vpc"
  type        = list(string)
}
variable "on_prem_vm_names" {
  description = "List of test VM names to create in on-prem-vpc"
  type        = list(string)
}

variable "on_prem_vm_machine_type" {
  description = "Machine type for on-prem test VMs"
  type        = string
}

variable "on_prem_vm_zone" {
  description = "Zone for on-prem test VMs"
  type        = string
}

variable "iap_ssh_source_ranges" {
  description = "Source CIDR ranges allowed to SSH via Identity-Aware Proxy"
  type        = list(string)
}

variable "icmp_source_ranges" {
  description = "Source CIDR ranges allowed to send ICMP traffic"
  type        = list(string)
}

variable "http_source_ranges" {
  description = "Source CIDR ranges allowed to reach HTTP/HTTPS instances"
  type        = list(string)
}

variable "http_target_tags" {
  description = "Network tags targeted by the HTTP/HTTPS firewall rule"
  type        = list(string)
}

variable "http_ports" {
  description = "TCP ports allowed for web traffic"
  type        = list(string)
}
variable "prod_iap_ssh_source_ranges" {
  description = "Source CIDR ranges allowed to SSH into prod-managenet via IAP"
  type        = list(string)
}

variable "prod_icmp_source_ranges" {
  description = "Source CIDR ranges allowed to send ICMP traffic to prod-managenet"
  type        = list(string)
}

variable "prod_http_source_ranges" {
  description = "Source CIDR ranges allowed to reach HTTP/HTTPS instances in prod-managenet"
  type        = list(string)
}

variable "prod_http_target_tags" {
  description = "Network tags targeted by the HTTP/HTTPS firewall rule in prod-managenet"
  type        = list(string)
}

variable "prod_http_ports" {
  description = "TCP ports allowed for web traffic in prod-managenet"
  type        = list(string)
}

variable "dev_webserver2_name" {
  description = "Name of the dev Apache web server instance in dev-managenet"
  type        = string
}

variable "dev_webserver2_machine_type" {
  description = "Machine type for dev-webserver2"
  type        = string
}

variable "dev_webserver2_zone" {
  description = "Compute zone for dev-webserver2"
  type        = string
}

variable "dev_webserver2_image" {
  description = "Boot disk image for dev-webserver2"
  type        = string
}
variable "enable_dev_nat" {
  description = "Enable or disable Cloud Router and Cloud NAT for dev-managenet"
  type        = bool
}

variable "dev_nat_router_name" {
  description = "Name of the Cloud Router created with Cloud NAT in dev-managenet"
  type        = string
}

variable "dev_nat_name" {
  description = "Name of the Cloud NAT gateway in dev-managenet"
  type        = string
}
variable "enable_prod_nat" {
  description = "Enable or disable Cloud Router and Cloud NAT for prod-managenet"
  type        = bool
}

variable "prod_nat_router_name" {
  description = "Name of the Cloud Router created with Cloud NAT in prod-managenet"
  type        = string
}

variable "prod_nat_name" {
  description = "Name of the Cloud NAT gateway in prod-managenet"
  type        = string
}

variable "prod_webserver_3_name" {
  description = "Name of the production Apache web server instance in prod-managenet"
  type        = string
}

variable "prod_webserver_3_machine_type" {
  description = "Machine type for prod-webserver-3"
  type        = string
}

variable "prod_webserver_3_zone" {
  description = "Compute zone for prod-webserver-3"
  type        = string
}

variable "prod_webserver_3_image" {
  description = "Boot disk image for prod-webserver-3"
  type        = string
}

variable "enable_vpc_peering" {
  description = "Enable or disable VPC peering between dev-managenet and prod-managenet"
  type        = bool
}

variable "vpc_peering_prefix" {
  description = "Prefix used for the bidirectional VPC peering names"
  type        = string
}
