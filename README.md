# GCP Network Infrastructure — Development (`dev-managenet`)

Terraform configuration for provisioning an isolated Google Cloud Platform (GCP) development Virtual Private Cloud (`dev-managenet`) and primary subnetwork (`dev-primary-subnet`) using upstream Cloud Foundation Toolkit (CFT) submodules from [`terraform-google-modules/terraform-google-network`](https://github.com/terraform-google-modules/terraform-google-network).

## Architecture Overview

* **Target Project:** `gcp-networking-489914`
* **VPC Network:** `dev-managenet` (`auto_create_subnetworks = false`, `routing_mode = "REGIONAL"`, `bgp_best_path_selection_mode = "LEGACY"`)
* **Primary Subnet:** `dev-primary-subnet` (`10.10.1.0/24` in `us-east1`)
* **Subnet Settings:** Private Google Access enabled (`subnet_private_access = "true"`), VPC Flow Logs disabled (`subnet_flow_logs = "false"`)

## Repository Structure

```text
environments/prod/
├── providers.tf   # Terraform block, Google provider version constraint (>= 8.6.0, < 9.0.0), and project config
├── main.tf        # VPC and subnet module definitions sourced from terraform-google-network
├── variables.tf   # Input variable declarations and default values
├── dev.tfvars     # Environment-specific variable overrides for dev
└── outputs.tf     # Exported VPC name, subnet name, CIDR range, and clean subnet metadata map
