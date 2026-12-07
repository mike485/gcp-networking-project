

module "dev_managenet_firewall" {
  source = "git::https://github.com/terraform-google-modules/terraform-google-network.git//modules/firewall-rules"

  project_id   = var.project_id
  network_name = module.dev_managenet_vpc.network_name
  depends_on   = [module.dev_managenet_vpc]

  ingress_rules = [
    {
      name                    = "dev-managenet-allow-iap-ssh"
      description             = "Allow SSH from Google Cloud IAP"
      priority                = 1000
      ranges                  = ["35.235.240.0/20"]
      source_tags             = null
      source_service_accounts = null
      target_tags             = null
      target_service_accounts = null
      allow = [
        {
          protocol = "tcp"
          ports    = ["22"]
        }
      ]
      deny       = []
      log_config = null
    },
    {
      name                    = "dev-managenet-allow-icmp"
      description             = "Allow ICMP ingress traffic to dev-managenet"
      priority                = 1000
      ranges                  = ["0.0.0.0/0"]
      source_tags             = null
      source_service_accounts = null
      target_tags             = null
      target_service_accounts = null
      allow = [
        {
          protocol = "icmp"
          ports    = []
        }
      ]
      deny       = []
      log_config = null
    },
    {
      name                    = "allow-http-traffic"
      description             = "Allow HTTP and HTTPS traffic to instances tagged http-server"
      priority                = 1000
      ranges                  = ["0.0.0.0/0"]
      source_tags             = null
      source_service_accounts = null
      target_tags             = ["http-server"]
      target_service_accounts = null
      allow = [
        {
          protocol = "tcp"
          ports    = ["80", "443"]
        }
      ]
      deny       = []
      log_config = null
    }
  ]
}
module "prod_managenet_firewall" {
  source = "git::https://github.com/terraform-google-modules/terraform-google-network.git//modules/firewall-rules"

  project_id   = var.project_id
  network_name = module.prod_managenet_vpc.network_name
  depends_on   = [module.prod_managenet_vpc]

  ingress_rules = [
    {
      name                    = "prod-managenet-allow-iap-ssh"
      description             = "Allow SSH from Google Cloud IAP"
      priority                = 1000
      ranges                  = var.prod_iap_ssh_source_ranges
      source_tags             = null
      source_service_accounts = null
      target_tags             = null
      target_service_accounts = null
      allow = [
        {
          protocol = "tcp"
          ports    = ["22"]
        }
      ]
      deny       = []
      log_config = null
    },
    {
      name                    = "prod-managenet-allow-icmp"
      description             = "Allow ICMP ingress traffic to prod-managenet"
      priority                = 1000
      ranges                  = var.prod_icmp_source_ranges
      source_tags             = null
      source_service_accounts = null
      target_tags             = null
      target_service_accounts = null
      allow = [
        {
          protocol = "icmp"
          ports    = []
        }
      ]
      deny       = []
      log_config = null
    },
    {
      name                    = "prod-managenet-allow-http-traffic"
      description             = "Allow HTTP and HTTPS traffic to instances tagged http-server"
      priority                = 1000
      ranges                  = var.prod_http_source_ranges
      source_tags             = null
      source_service_accounts = null
      target_tags             = var.prod_http_target_tags
      target_service_accounts = null
      allow = [
        {
          protocol = "tcp"
          ports    = var.prod_http_ports
        }
      ]
      deny       = []
      log_config = null
    }
  ]
}
module "on_prem_firewall" {
  source = "git::https://github.com/terraform-google-modules/terraform-google-network.git//modules/firewall-rules"

  project_id   = var.project_id
  network_name = module.on_prem_vpc.network_name
  depends_on   = [module.on_prem_vpc]

  ingress_rules = [
    {
      name                    = "on-prem-allow-internal"
      description             = "Allow internal traffic within simulated on-premise ranges"
      priority                = 1000
      ranges                  = var.on_prem_internal_source_ranges
      source_tags             = null
      source_service_accounts = null
      target_tags             = null
      target_service_accounts = null
      allow = [
        {
          protocol = "tcp"
          ports    = []
        },
        {
          protocol = "udp"
          ports    = []
        },
        {
          protocol = "icmp"
          ports    = []
        }
      ]
      deny       = []
      log_config = null
    },
    {
      name                    = "on-prem-allow-iap-ssh"
      description             = "Allow SSH from Google Cloud IAP"
      priority                = 1000
      ranges                  = var.on_prem_iap_ssh_source_ranges
      source_tags             = null
      source_service_accounts = null
      target_tags             = null
      target_service_accounts = null
      allow = [
        {
          protocol = "tcp"
          ports    = ["22"]
        }
      ]
      deny       = []
      log_config = null
    },
    {
      name                    = "on-prem-allow-icmp"
      description             = "Allow ICMP ingress traffic to on-prem-vpc"
      priority                = 1000
      ranges                  = var.on_prem_icmp_source_ranges
      source_tags             = null
      source_service_accounts = null
      target_tags             = null
      target_service_accounts = null
      allow = [
        {
          protocol = "icmp"
          ports    = []
        }
      ]
      deny       = []
      log_config = null
    }
  ]
}