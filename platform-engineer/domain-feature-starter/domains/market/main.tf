terraform {
  required_version = ">= 1.4.0"
}

module "domain" {
  source = "../../modules/domain"

  domain              = "market"
  environment         = "dev"
  catalog_name        = "market_dev"
  data_classification = "internal"
  owner_group         = "grp-market-data"
}

output "domain_configuration" {
  value = module.domain.configuration
}
