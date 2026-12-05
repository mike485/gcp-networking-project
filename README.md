# GCP Network Module Sandbox (`terraform-google-network`)

Lab repository for testing and experimenting with submodules from [`terraform-google-modules/terraform-google-network`](https://github.com/terraform-google-modules/terraform-google-network) (`//modules/vpc`, `//modules/subnets`, and `//modules/firewall-rules`) in Google Cloud project `gcp-networking-489914`.

## Purpose

This repository exists solely as a sandbox to test module inputs, outputs, variable wiring, and firewall rule behavior across sample networks (`dev-managenet`, `prod-managenet`, and `on-prem-vpc`).

## Repository Layout

```text
gcp-networking-project/
├── environments/
│   ├── dev/
│   │   ├── providers.tf
│   │   ├── main.tf
│   │   ├── firewall.tf
│   │   ├── variables.tf
│   │   ├── terraform.tfvars
│   │   └── outputs.tf
│   └── prod/
│       ├── providers.tf
│       ├── main.tf
│       ├── firewall.tf
│       ├── variables.tf
│       ├── terraform.tfvars
│       └── outputs.tf
└── README.md
