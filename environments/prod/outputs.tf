
#-------------------dev-managenet outputs-------------------

output "dev_vpc_name" {
  description = "Name of the development VPC network"
  value       = module.dev_managenet_vpc.network_name
}

output "dev_subnet_name" {
  description = "Configured primary subnet name"
  value       = var.dev_subnet_name
}

output "dev_subnet_ip_cidr_range" {
  description = "Configured primary subnet IPv4 CIDR range"
  value       = var.dev_subnet_ip_cidr_range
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

output "dev_vm_internal_ips" {
  description = "Map of dev VM names to their internal IPv4 addresses and zones"
  value = {
    for k, vm in google_compute_instance.dev_vms : k => {
      zone        = vm.zone
      internal_ip = vm.network_interface[0].network_ip
    }
  }
}

output "dev_firewall_rules" {
  description = "Clean map of ingress/egress firewall rules created for dev-managenet"
  value = {
    for k, v in module.dev_managenet_firewall.firewall_rules_ingress_egress : k => {
      name      = v.name
      id        = v.id
      network   = v.network
      direction = v.direction
      priority  = v.priority
      self_link = v.self_link
    }
  }
}


output "dev_vms" {
  description = "Map of dev VM details including zone, internal IPv4 address, and self-link"
  value = {
    for k, vm in google_compute_instance.dev_vms : k => {
      name         = vm.name
      zone         = vm.zone
      machine_type = vm.machine_type
      internal_ip  = vm.network_interface[0].network_ip
      self_link    = vm.self_link
    }
  }
}
output "dev_webserver2" {
  description = "Details for dev-webserver2 in dev-managenet"
  value = {
    name         = google_compute_instance.dev_webserver2.name
    zone         = google_compute_instance.dev_webserver2.zone
    machine_type = google_compute_instance.dev_webserver2.machine_type
    tags         = google_compute_instance.dev_webserver2.tags
    internal_ip  = google_compute_instance.dev_webserver2.network_interface[0].network_ip
    self_link    = google_compute_instance.dev_webserver2.self_link
  }
}

#-------------------prod-managenet outputs-------------------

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
output "prod_vms" {
  description = "Map of prod VM details including zone, internal IPv4 address, and self-link"
  value = {
    for k, vm in google_compute_instance.prod_vms : k => {
      name         = vm.name
      zone         = vm.zone
      machine_type = vm.machine_type
      internal_ip  = vm.network_interface[0].network_ip
      self_link    = vm.self_link
    }
  }
}

output "prod_firewall_rules" {
  description = "Clean map of ingress/egress firewall rules created for prod-managenet"
  value = {
    for k, v in module.prod_managenet_firewall.firewall_rules_ingress_egress : k => {
      name      = v.name
      id        = v.id
      network   = v.network
      direction = v.direction
      priority  = v.priority
      self_link = v.self_link
    }
  }
}
output "prod_webserver_3" {
  description = "Details for prod-webserver-3 in prod-managenet"
  value = {
    name         = google_compute_instance.prod_webserver_3.name
    zone         = google_compute_instance.prod_webserver_3.zone
    machine_type = google_compute_instance.prod_webserver_3.machine_type
    tags         = google_compute_instance.prod_webserver_3.tags
    internal_ip  = google_compute_instance.prod_webserver_3.network_interface[0].network_ip
    self_link    = google_compute_instance.prod_webserver_3.self_link
  }
}


#-------------------on-prem-vpc outputs-------------------


output "on_prem_vpc_name" {
  description = "Name of the simulated on-premises VPC network"
  value       = module.on_prem_vpc.network_name
}

output "on_prem_subnet_1_name" {
  description = "Configured primary subnet name for on_prem_vpc"
  value       = var.on_prem_subnet_1_name
}

output "on_prem_subnet_1_ip_cidr_range" {
  description = "Configured primary subnet IPv4 CIDR range for on_prem_vpc"
  value       = var.on_prem_subnet_1_ip_cidr_range
}

output "on_prem_subnets_output" {
  description = "Clean map of on-premises subnet CIDRs, self-links, and regions"
  value = {
    for k, v in module.on_prem_subnets.subnets : k => {
      ip_cidr_range = v.ip_cidr_range
      self_link     = v.self_link
      region        = v.region
    }
  }
}

output "on_prem_vms" {
  description = "Map of on-prem VM details including zone, internal IPv4 address, and self-link"
  value = {
    for k, vm in google_compute_instance.on_prem_vms : k => {
      name         = vm.name
      zone         = vm.zone
      machine_type = vm.machine_type
      internal_ip  = vm.network_interface[0].network_ip
      self_link    = vm.self_link
    }
  }
}
output "on_prem_firewall_rules" {
  description = "Clean map of ingress/egress firewall rules created for on-prem-vpc"
  value = {
    for k, v in module.on_prem_firewall.firewall_rules_ingress_egress : k => {
      name      = v.name
      id        = v.id
      network   = v.network
      direction = v.direction
      priority  = v.priority
      self_link = v.self_link
    }
  }
}
output "dev_cloud_nat" {
  description = "Cloud Router and Cloud NAT details for dev-managenet (null when enable_dev_nat is false)"
  value = length(module.dev_cloud_nat) > 0 ? {
    enabled     = true
    region      = var.dev_region
    router_name = var.dev_nat_router_name
    nat_name    = var.dev_nat_name
    module_out  = module.dev_cloud_nat[0]
    } : {
    enabled     = false
    region      = var.dev_region
    router_name = null
    nat_name    = null
    module_out  = null
  }
}

output "prod_cloud_nat" {
  description = "Cloud Router and Cloud NAT details for prod-managenet (null when enable_prod_nat is false)"
  value = length(module.prod_cloud_nat) > 0 ? {
    enabled     = true
    region      = var.prod_region
    router_name = var.prod_nat_router_name
    nat_name    = var.prod_nat_name
    module_out  = module.prod_cloud_nat[0]
    } : {
    enabled     = false
    region      = var.prod_region
    router_name = null
    nat_name    = null
    module_out  = null
  }
}

#-------------------VPC Peering Prod to DEV -------------------

output "dev_prod_peering" {
  description = "Bidirectional VPC peering details between dev-managenet and prod-managenet (null when enable_vpc_peering is false)"
  value = length(module.dev_prod_peering) > 0 ? {
    enabled               = true
    prefix                = var.vpc_peering_prefix
    local_network_peering = module.dev_prod_peering[0].local_network_peering
    peer_network_peering  = module.dev_prod_peering[0].peer_network_peering
    } : {
    enabled               = false
    prefix                = var.vpc_peering_prefix
    local_network_peering = null
    peer_network_peering  = null
  }
}

