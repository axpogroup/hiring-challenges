# Platform Engineer Challenge

## Introduction

Axpo's data platform serves multiple business domains. The platform team provides shared infrastructure and reusable Terraform modules, while domain teams use the platform to build and operate their own data products.

Different domains can have different owners, data classifications, and regulatory requirements. The platform should make the safe and compliant path repeatable without treating every domain as identical.

This challenge focuses on how you would model that work in Terraform. It does not require knowledge of Axpo's internal implementation or access to our repositories.

## Scenario

A new business domain, **Human Resources**, is joining an existing Azure Databricks-based data platform. The platform already supports multiple domains and environments. HR data is sensitive and must only be accessible to approved identities. Another domain with less restrictive data may be onboarded later.

The platform team wants a maintainable onboarding pattern that can be reviewed, applied, and operated consistently. Assume Azure core services such as storage, Key Vault, and monitoring are available.

## Your task

Create a small Terraform example that shows how you would onboard the HR domain. You may use real Terraform for the parts you know and clearly mark pseudocode or assumptions for anything outside your experience.

Your proposal should make clear:

1. **Reusable platform and domain configuration:** What is owned by the platform team, what is configured per domain, and how do the two connect?
2. **Environment support:** How would the pattern handle development, test, and production without duplicating everything or accidentally sharing sensitive data?
3. **Access boundaries:** How would you represent domain ownership and least-privilege access? Include at least one concrete example, such as catalog/schema grants, storage access, or an external location.
4. **Regulatory differences:** How would the design express different data classification or regulatory needs between HR and another domain? Explain which controls are enforced centrally and which are domain-specific.
5. **Change and review:** How would a change to a shared module be tested and introduced to existing domains?

You do not need to provision a complete working platform. Focus on the Terraform structure, interfaces, and a small representative resource or policy.

## Deliverables

- A small Terraform code sample or repository-style file layout.
- A short README describing the assumptions, how HR is onboarded, and how a second domain would be added.
- A brief explanation of the main design choices and trade-offs.

## Time and format

- Spend **up to 3 hours** preparing.
- Walk us through your proposal in **10 minutes**, followed by discussion.
- You do not need Azure credentials or a deployed environment. Validation with `terraform fmt` or `terraform validate` is welcome but not required.
- If a requirement is unclear, state the question you would raise with the platform, security, or domain team.

## What we look for

- Clear Terraform boundaries between shared platform capabilities and domain configuration.
- A pattern that can be reused across domains and environments.
- Practical access controls and an explicit treatment of sensitive or regulated data.
- Safe handling of shared-module changes and existing consumers.
- A concise explanation of assumptions, trade-offs, and open questions.

There is no single expected module structure or regulatory framework. We are interested in how you make requirements explicit and turn them into repeatable, reviewable infrastructure.

Good luck, and we look forward to discussing your approach.
