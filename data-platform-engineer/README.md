# Hybrid Data Platform Challenge

**Preparation:** up to 2 hours · **Discussion:** 30 minutes  
**Format:** one simple architecture diagram and a short decision note. No deployment is required.

## Scenario

Axpo runs its data platform on Azure Databricks. Many jobs are straightforward Python or SQL workloads and may not benefit from Spark parallelism, while serverless compute costs are high.

The team is considering running some of these jobs on premises and publishing their output for Databricks to consume. Unity Catalog Open Source (UC OSS) is one option being discussed for cataloging the data. The runtime could be an existing server or VM, Kubernetes, or another suitable option.

Assess the idea. Recommend how you would identify a good pilot and what you would validate before making a decision. You may recommend a limited move, a different design, or no move.

## Your task

Prepare a concise proposal that explains:

1. **Workload choice:** What characteristics make a job a good or poor fit for on-premises execution? What cost and operational information would you collect before claiming savings?
2. **Data path:** Where would the data files live, how would the on-prem job publish them, and how would Databricks discover and consume them? Explain the role of the table format and catalog. Verify the proposed UC OSS and Databricks integration rather than assuming compatibility; a catalog does not transfer the data files.
3. **Infrastructure and controls:** Sketch the network path and security boundaries. Describe how you would handle identity, secrets, firewall rules, monitoring, recovery, and ownership. Explain whether an existing server/VM, Kubernetes, or a Mac mini prototype is appropriate for the pilot and what it would take to support it.
4. **Pilot decision:** Define a small proof of concept, measurable success criteria, and a rollback or stop plan.

State your assumptions and the questions you would raise with the platform, network, security, and data teams. No code, Terraform, Kubernetes manifests, or working pipeline are required. Focus on the decision and the evidence behind it.

## Deliverables

Create a branch with your name and be sure you push the following:
- One architecture diagram and up to one page of notes.
- A short list of workload-selection criteria and cost data to collect.
- A pilot plan with measurable acceptance criteria.

## Discussion

We will explore your assumptions, design choices, and reasoning. Be ready to explain what you would validate first and what could make the proposal more expensive, less reliable, or less secure than expected.

You do not need prior knowledge of Axpo's internal infrastructure.
