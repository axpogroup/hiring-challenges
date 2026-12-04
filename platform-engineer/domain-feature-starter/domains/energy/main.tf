terraform {
  required_version = ">= 1.4.0"
}

module "domain" {
  source = "../../modules/domain"

  domain              = "energy"
  environment         = "dev"
  catalog_name        = "energy_dev"
  data_classification = "confidential"
  owner_group         = "grp-energy-data"
}

output "domain_configuration" {
  value = module.domain.configuration
}
