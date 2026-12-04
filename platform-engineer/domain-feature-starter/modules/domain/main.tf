resource "terraform_data" "domain_configuration" {
  input = {
    domain               = var.domain
    environment          = var.environment
    catalog_name         = var.catalog_name
    data_classification  = var.data_classification
    owner_group          = var.owner_group
  }
}
