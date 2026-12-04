# GCP Dual-VPC Networking Lab (`dev-managenet` & `prod-managenet`)

Terraform configuration for provisioning dual Google Cloud Platform (GCP) Virtual Private Cloud (VPC) networks (`dev-managenet` in `us-east1` and `prod-managenet` in `us-central1`) and their primary subnetworks using upstream Cloud Foundation Toolkit (CFT) submodules from [`terraform-google-modules/terraform-google-network`](https://github.com/terraform-google-modules/terraform-google-network).

**Repository:** `https://github.com/mike485/gcp-networking-project.git`

## Architecture Overview

* **Target Project:** `gcp-networking-489914`
* **Development VPC (`dev-managenet`):** `auto_create_subnetworks = false`, `routing_mode = "REGIONAL"`, `bgp_best_path_selection_mode = "LEGACY"`
  * **Primary Subnet:** `dev-primary-subnet` (`10.10.1.0/24` in `us-east1`), Private Google Access enabled (`"true"`), VPC Flow Logs disabled (`"false"`)
* **Production VPC (`prod-managenet`):** `auto_create_subnetworks = false`, `routing_mode = "REGIONAL"`, `bgp_best_path_selection_mode = "LEGACY"`
  * **Primary Subnet:** `prod-primary-subnet` (`10.20.1.0/24` in `us-central1`), Private Google Access enabled (`"true"`), VPC Flow Logs disabled (`"false"`)
* **Module Pattern:** Uses `git::https://github.com/terraform-google-modules/terraform-google-network.git//modules/vpc` and `//modules/subnets` with explicit `depends_on` ordering from VPC to subnets.

## Project Structure

```text
gcp-networking-project/
├── providers.tf         # Terraform block, Google provider version constraint (>= 8.6.0, < 9.0.0), and project config
├── main.tf              # dev_managenet and prod_managenet VPC and subnet module blocks
├── variables.tf         # Input variable declarations and defaults for dev and prod
├── terraform.tfvars     # Environment variable values for dev and prod
├── outputs.tf           # Exported VPC names, subnet names, CIDRs, and clean subnet metadata maps
└── README.md            # Project documentation
