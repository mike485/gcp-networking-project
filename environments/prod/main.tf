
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
      subnet_name           = "dev-primary-subnet"
      subnet_ip             = "10.10.1.0/24"
      subnet_region         = "us-east1"
      description           = "Description of the development subnet"
      subnet_private_access = "true"
       subnet_flow_logs     = "false"
    }
  ]
}

