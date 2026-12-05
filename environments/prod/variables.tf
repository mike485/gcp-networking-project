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