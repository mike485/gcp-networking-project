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
variable "region" {
  description = "GCP region for the development subnet"
  type        = string
  default     = "us-east1"
}

variable "subnet_name" {
  description = "Name of the development subnet"
  type        = string
  default     = "dev-primary-subnet"
}

variable "subnet_ip_cidr_range" {
  description = "Primary IPv4 CIDR range of the development subnet"
  type        = string
  default     = "10.10.1.0/24"
}

variable "subnet_description" {
  description = "Description of the development subnet"
  type        = string
  default     = "Description of the development subnet"
}