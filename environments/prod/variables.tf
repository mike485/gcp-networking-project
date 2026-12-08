variable "project_id" {
  description = "Target Google Cloud project ID"
  type        = string
  default     = "gcp-networking-489914"
}
variable "dev_network_name" {
  type        = string
  description = "Name of the development VPC network"
  default     = "dev-managenet"
}
variable "dev_region" {
  description = "GCP region for the development subnet"
  type        = string
  default     = "us-east1"
}

variable "dev_subnet_name" {
  description = "Name of the development subnet"
  type        = string
  default     = "dev-primary-subnet"
}

variable "dev_subnet_ip_cidr_range" {
  description = "Primary IPv4 CIDR range of the development subnet"
  type        = string
  default     = "10.10.1.0/24"
}

variable "dev_subnet_description" {
  description = "Description of the development subnet"
  type        = string
  default     = "Description of the development subnet"
}

variable "dev_vm_names" {
  description = "List of test VM names to create in dev-managenet"
  type        = list(string)
  default     = ["dev-vm-1"]
}

variable "dev_vm_machine_type" {
  description = "Machine type for dev test VMs"
  type        = string
  default     = "e2-micro"
}

variable "dev_vm_zone" {
  description = "Zone for dev test VMs"
  type        = string
  default     = "us-east1-b"
}


variable "prod_network_name" {
  description = "Name of the production VPC network"
  type        = string
  default     = "prod-managenet"
}

variable "prod_region" {
  description = "GCP region for the production subnet"
  type        = string
  default     = "us-central1"
}

variable "prod_subnet_name" {
  description = "Name of the production primary subnet"
  type        = string
  default     = "prod-primary-subnet"
}

variable "prod_subnet_ip_cidr_range" {
  description = "Primary IPv4 CIDR range of the production subnet"
  type        = string
  default     = "10.20.1.0/24"
}

variable "prod_subnet_description" {
  description = "Description of the production subnet"
  type        = string
  default     = "Primary subnet for prod-managenet in us-central1"
}

variable "prod_vm_names" {
  description = "List of test VM names to create in prod-managenet"
  type        = list(string)
  default     = ["prod-vm-1"]
}

variable "prod_vm_machine_type" {
  description = "Machine type for dev test VMs"
  type        = string
  default     = "e2-micro"
}

variable "prod_vm_zone" {
  description = "Zone for dev test VMs"
  type        = string
  default     = "us-central1-a"
}
variable "on_prem_network_name" {
  description = "Name of the simulated on-premises VPC network"
  type        = string
  default     = "on-prem-vpc"
}

variable "on_prem_subnet_1_region" {
  description = "GCP region for the on-premises subnet"
  type        = string
  default     = "us-central1"
}

variable "on_prem_subnet_1_name" {
  description = "Name of the on-premises primary subnet"
  type        = string
  default     = "on-prem-primary-subnet"
}

variable "on_prem_subnet_1_ip_cidr_range" {
  description = "Primary IPv4 CIDR range of the on-premises subnet"
  type        = string
  default     = "192.168.10.0/24"
}

variable "on_prem_subnet_1_description" {
  description = "Description of the on-premises primary subnet"
  type        = string
  default     = "Primary subnet for simulated on-premises network"
}

variable "on_prem_internal_source_ranges" {
  description = "Source CIDR ranges allowed for internal tcp, udp, and icmp traffic on on-prem-vpc"
  type        = list(string)
  default     = ["192.168.0.0/16"]
}

variable "on_prem_iap_ssh_source_ranges" {
  description = "Source CIDR ranges allowed to SSH into on-prem-vpc via IAP"
  type        = list(string)
  default     = ["35.235.240.0/20"]
}

variable "on_prem_icmp_source_ranges" {
  description = "Source CIDR ranges allowed to send ICMP traffic to on-prem-vpc"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}
variable "iap_ssh_source_ranges" {
  description = "Source CIDR ranges allowed to SSH via Identity-Aware Proxy"
  type        = list(string)
  default     = ["35.235.240.0/20"]
}

variable "icmp_source_ranges" {
  description = "Source CIDR ranges allowed to send ICMP traffic"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "http_source_ranges" {
  description = "Source CIDR ranges allowed to reach HTTP/HTTPS instances"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "http_target_tags" {
  description = "Network tags targeted by the HTTP/HTTPS firewall rule"
  type        = list(string)
  default     = ["http-server"]
}

variable "http_ports" {
  description = "TCP ports allowed for web traffic"
  type        = list(string)
  default     = ["80", "443"]
}
variable "prod_iap_ssh_source_ranges" {
  description = "Source CIDR ranges allowed to SSH into prod-managenet via IAP"
  type        = list(string)
  default     = ["35.235.240.0/20"]
}

variable "prod_icmp_source_ranges" {
  description = "Source CIDR ranges allowed to send ICMP traffic to prod-managenet"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "prod_http_source_ranges" {
  description = "Source CIDR ranges allowed to reach HTTP/HTTPS instances in prod-managenet"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "prod_http_target_tags" {
  description = "Network tags targeted by the HTTP/HTTPS firewall rule in prod-managenet"
  type        = list(string)
  default     = ["http-server"]
}

variable "prod_http_ports" {
  description = "TCP ports allowed for web traffic in prod-managenet"
  type        = list(string)
  default     = ["80", "443"]
}