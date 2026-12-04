Terraform configuration for Google Cloud networking and Compute Engine resources.

## File layout

- `backend.tf` configures the GCS state backend.
- `providers.tf` declares the Google provider and project.
- `main.tf` VPC and subnet configuration.
- `prod.tfvars` Specific values (CIDRs, names, region).
- `variables.tf` and `outputs.tf` declare the root module's inputs and outputs.

All `.tf` files in this directory are loaded together as one Terraform root module. Splitting resources across files is for readability; it does not change module boundaries or resource addresses.
