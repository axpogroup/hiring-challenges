output "configuration" {
  description = "Mock domain configuration represented in the local Terraform plan."
  value       = terraform_data.domain_configuration.output
}
