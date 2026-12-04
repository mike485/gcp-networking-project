variable "project_id" {
  description = "Target Google Cloud project ID"
  type        = string
  default     = "gcp-networking-489914"
}
variable "dev_network_name" {
  type        = string
  description = "Name of the production VPC network"
  default     = "dev-managenet"
}
