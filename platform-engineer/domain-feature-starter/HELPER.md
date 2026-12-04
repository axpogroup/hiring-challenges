# Domain Feature Starter

This is a small, local-only example of two domain stacks calling one shared Terraform module. It is scaffolding for the challenge, not Axpo production code.

The `energy` domain is requesting a new ingestion capability. `market` is an existing domain and should remain unchanged. The shared module currently has no ingestion feature.

## What is included

- `modules/domain`: a minimal shared module for domain metadata.
- `domains/energy` and `domains/market`: independent example roots that use the module.
- `data/readings.csv`: synthetic records for the data validation discussion.

The `terraform_data` resource only records the example configuration in a Terraform plan. It does not create Azure, Databricks, network, or database resources. Do not add credentials or attempt to connect to real services.

## Local checks

Terraform 1.4 or newer is required. From the repository root, run:

```sh
terraform -chdir=data-platform-engineer/domain-feature-starter/domains/energy init -backend=false
terraform -chdir=data-platform-engineer/domain-feature-starter/domains/energy validate
terraform -chdir=data-platform-engineer/domain-feature-starter/domains/energy plan
```

Repeat with `domains/market` to inspect the other domain's baseline. The challenge does not require a cloud deployment.

## Candidate task

Extend the shared pattern to represent an optional feature for `energy`, and show how you would prevent accidental enablement for `market`. Keep the change small, explain what the local plan can and cannot prove, and describe the additional Databricks integration checks you would run in a development workspace.
