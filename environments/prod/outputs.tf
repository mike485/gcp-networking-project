output "dev_vpc_name" {
  description = "Name of the development VPC network"
  value       = module.dev_managenet_vpc.network_name
}

output "dev_subnet_name" {
  description = "Configured primary subnet name"
  value       = var.subnet_name
}

output "dev_subnet_ip_cidr_range" {
  description = "Configured primary subnet IPv4 CIDR range"
  value       = var.subnet_ip_cidr_range
}

output "dev_subnets_output" {
  description = "Clean map of development subnet names, CIDRs, and self-links"
  value = {
    for k, v in module.dev_managenet_subnets.subnets : k => {
      ip_cidr_range = v.ip_cidr_range
      self_link     = v.self_link
      region        = v.region
    }
  }
}
output "prod_vpc_name" {
  description = "Name of the production VPC network"
  value       = module.prod_managenet_vpc.network_name
}

output "prod_subnet_name" {
  description = "Configured production primary subnet name"
  value       = var.prod_subnet_name
}

output "prod_subnet_ip_cidr_range" {
  description = "Configured production primary subnet IPv4 CIDR range"
  value       = var.prod_subnet_ip_cidr_range
}

output "prod_subnets_output" {
  description = "Clean map of production subnet CIDRs, self-links, and regions"
  value = {
    for k, v in module.prod_managenet_subnets.subnets : k => {
      ip_cidr_range = v.ip_cidr_range
      self_link     = v.self_link
      region        = v.region
    }
  }
}