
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
      subnet_name           = var.subnet_name
      subnet_ip             = var.subnet_ip_cidr_range
      subnet_region         = var.dev_region
      description           = var.subnet_description
      subnet_private_access = "true"
      subnet_flow_logs      = "false"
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
    }
  ]
}