# gcp-networking-project
gcp-network-prod-lab/
├── environments/
│   ├── dev/
│   │   ├── backend.tf       # Dev remote state path/prefix
│   │   ├── providers.tf     # Required providers and google provider block
│   │   ├── main.tf          # Dev VPC and subnet configuration
│   │   ├── variables.tf     # Dev input variable declarations
│   │   ├── outputs.tf       # Dev outputs
│   │   └── dev.tfvars       # Dev-specific values (CIDRs, names, region)
│   └── prod/
│       ├── backend.tf.      # Prod remote state path/prefix
│       ├── providers.tf.    # Required providers and google provider block
│       ├── main.tf          # Prod VPC and subnet configuration
│       ├── variables.tf.    # Prod input variable declarations
│       ├── outputs.tf       # Prod outputs
│       └── prod.tfvars      # Prod-specific values (CIDRs, names, region)
└── modules/                 # Optional: shared custom modules
