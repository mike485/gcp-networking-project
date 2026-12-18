
module "dev_managenet_vpc" {
  source = "git::https://github.com/terraform-google-modules/terraform-google-network.git//modules/vpc"

  project_id                   = var.project_id
  network_name                 = var.dev_network_name
  auto_create_subnetworks      = false
  routing_mode                 = "REGIONAL"
  bgp_best_path_selection_mode = "LEGACY"

}
module "dev_managenet_subnets" {
  source = "git::https://github.com/terraform-google-modules/terraform-google-network.git//modules/subnets"

  project_id   = var.project_id
  network_name = module.dev_managenet_vpc.network_name
  depends_on   = [module.dev_managenet_vpc]

  subnets = [
    {
      subnet_name           = var.dev_subnet_name
      subnet_ip             = var.dev_subnet_ip_cidr_range
      subnet_region         = var.dev_region
      description           = var.dev_subnet_description
      subnet_private_access = "true"
      subnet_flow_logs      = "false"
      stack_type            = "IPV4_ONLY"
    }
  ]
}

module "prod_managenet_vpc" {
  source = "git::https://github.com/terraform-google-modules/terraform-google-network.git//modules/vpc"

  project_id                   = var.project_id
  network_name                 = var.prod_network_name
  auto_create_subnetworks      = false
  routing_mode                 = "REGIONAL"
  bgp_best_path_selection_mode = "LEGACY"
}

module "prod_managenet_subnets" {
  source = "git::https://github.com/terraform-google-modules/terraform-google-network.git//modules/subnets"

  project_id   = var.project_id
  network_name = module.prod_managenet_vpc.network_name
  depends_on   = [module.prod_managenet_vpc]

  subnets = [
    {
      subnet_name           = var.prod_subnet_name
      subnet_ip             = var.prod_subnet_ip_cidr_range
      subnet_region         = var.prod_region
      description           = var.prod_subnet_description
      subnet_private_access = "true"
      subnet_flow_logs      = "false"
      stack_type            = "IPV4_ONLY"
    }
  ]
}
module "on_prem_vpc" {
  source = "git::https://github.com/terraform-google-modules/terraform-google-network.git//modules/vpc"

  project_id                   = var.project_id
  network_name                 = var.on_prem_network_name
  auto_create_subnetworks      = false
  routing_mode                 = "REGIONAL"
  bgp_best_path_selection_mode = "LEGACY"
}

module "on_prem_subnets" {
  source = "git::https://github.com/terraform-google-modules/terraform-google-network.git//modules/subnets"

  project_id   = var.project_id
  network_name = module.on_prem_vpc.network_name
  depends_on   = [module.on_prem_vpc]

  subnets = [
    {
      subnet_name           = var.on_prem_subnet_1_name
      subnet_ip             = var.on_prem_subnet_1_ip_cidr_range
      subnet_region         = var.on_prem_subnet_1_region
      description           = var.on_prem_subnet_1_description
      subnet_private_access = "true"
      subnet_flow_logs      = "false"
      stack_type            = "IPV4_ONLY"
    }
  ]
}
module "dev_cloud_nat" {
  count   = var.enable_dev_nat ? 1 : 0
  source  = "terraform-google-modules/cloud-nat/google"
  version = "~> 7.0"

  project_id = var.project_id
  region     = var.dev_region
  network    = module.dev_managenet_vpc.network_name

  create_router = true
  router        = var.dev_nat_router_name
  name          = var.dev_nat_name

  source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"

  depends_on = [module.dev_managenet_subnets]
}
module "prod_cloud_nat" {
  count   = var.enable_prod_nat ? 1 : 0
  source  = "terraform-google-modules/cloud-nat/google"
  version = "~> 7.0"

  project_id = var.project_id
  region     = var.prod_region
  network    = module.prod_managenet_vpc.network_name

  create_router = true
  router        = var.prod_nat_router_name
  name          = var.prod_nat_name

  source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"

  depends_on = [module.prod_managenet_subnets]
}
module "dev_prod_peering" {
  count   = var.enable_vpc_peering ? 1 : 0
  source  = "terraform-google-modules/network/google//modules/network-peering"
  version = "~> 18.0"

  prefix        = var.vpc_peering_prefix
  local_network = module.dev_managenet_vpc.network_self_link
  peer_network  = module.prod_managenet_vpc.network_self_link

  depends_on = [
    module.dev_managenet_subnets,
    module.prod_managenet_subnets,
  ]
}
#test

