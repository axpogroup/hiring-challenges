# Domain-Specific Feature Rollout Challenge

**Preparation:** up to 2 hours · **Discussion:** 30 minutes

Work in a branch of the provided challenge repository and share the branch name with us. A live deployment is not required.

## Scenario

The data platform uses shared Terraform modules and Databricks patterns across several domains. The **energy** domain wants to ingest data from an approved external database over private connectivity. The feature must be available to energy only; existing domains must remain unaffected.

The [`domain-feature-starter`](domain-feature-starter/) folder contains two local Terraform examples: energy and market. Its `terraform_data` resource is a mock; it creates no Azure or Databricks resources. Use the synthetic data below to plan your validation. Assume a development Databricks workspace and no live credentials.

| record_id | event_time_utc | updated_at_utc | value |
|---|---|---|---:|
| e-41 | 2026-10-03 10:00 | 2026-10-03 10:01 | 4.2 |
| e-41 | 2026-10-03 10:00 | 2026-10-03 10:01 | 4.2 |
| e-42 | 2026-10-03 10:05 | 2026-10-03 10:06 | null |
| e-43 | 2026-10-03 09:55 | 2026-10-03 10:12 | 3.8 |

The sample has a duplicate, a missing value, and a record whose event time is earlier than its update time. Explain what you would test and what source semantics or business rules you would confirm; do not assume zero or negative values are invalid.

## Your task

Show how you would introduce and safely roll out this capability using shared modules. In the starter, add an optional feature input to the shared module, enable it only in `domains/energy`, and leave `domains/market` unchanged. Explain what review or guard would prevent another domain from enabling it accidentally. Submit:

1. **A brief design** (diagram or notes) showing module and domain boundaries, the data path, and how the feature stays limited to energy.
2. **One focused change** to the starter: implement the opt-in module input and energy configuration, plus a check showing market remains unaffected. Pseudocode is fine where cloud-specific details are needed.
3. **A short rollout and test plan** covering Git/CI review, what you would validate in Databricks dev, and how you would disable or roll back the feature.

Mention key assumptions, failure signals, and which team owns the source, platform, and data pipeline. No cloud deployment or complete ingestion pipeline is expected. Keep the change in the challenge repository; do not modify platform or production repositories.

## Discussion

We’ll use the discussion to explore your design, assumptions, and reasoning across infrastructure, networking, and data engineering. Be ready to walk us through the choices you made and what you would investigate next.

You do not need prior knowledge of Axpo's internal implementation. Have fun!
