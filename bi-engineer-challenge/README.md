# Case: Production vs. Plan

## Purpose

This practical case assesses the core skills for a BI Engineer role: semantic modelling, DAX, useful reporting, data quality awareness, and enabling business users to work with data confidently. It uses fictional data only, with an optional capacity-analysis challenge.

**Suggested format:** Take-home exercise followed by a discussion in the next interview.

**Tools:** Complete the exercise in Power BI. Using another tool or creating something with AI is a plus.

## Brief

The Operations team wants a simple way to understand whether six fictional generation plants are meeting their monthly production plans over time. They need to see overall performance, compare plants, and explore changes across the three-year period by month, technology, and region.

The supplied data contains monthly actual and planned production for each plant. Build a small, understandable BI solution that answers:

- Is production on plan overall?
- Which plants or months are above or below plan?
- How can users explore the results without needing a new report for every question?

## Your Tasks

1. **Review the data.** Identify its likely grain, note any assumptions or quality concerns, and explain how you would handle them. Do not silently remove or change records.
2. **Design the semantic model.** Show or explain how you would organize the production data, plant details, and date information. A simple model diagram is sufficient.
3. **Define the key measures.** Provide measures for actual production, planned production, variance in MWh, and variance as a percentage of plan. Explain how they should behave when users filter the report.
4. **Create a report.** Include a clear summary, a trend view covering the last 12 months (starting 12 months before the month selected in the period slicer is a plus), and a way to compare plants. Make plan attainment easy to interpret. Include suitable filters for what you think is interesting.
5. **Make it self-service friendly.** Add clear titles and metric definitions. Prepare a short explanation of how a business user should explore the report and interpret the results.
6. **Walk us through your solution.** Explain the decisions you made as if presenting to an Operations user. Mention one improvement you would make with more time.

## Optional Extra Challenge

If you complete the core tasks, try this stretch challenge: use the installed capacity in the Plants table to explore how actual production compares with each plant’s theoretical maximum output over a selected period. Show or explain how you would calculate and present this comparison, and what caveats users should understand. This is optional and will not affect your core test assessment.

You may ask clarifying questions. State any assumptions you make. We are interested in your reasoning and communication, not visual polish or how much you can build in the time available.

## Dataset

Use the accompanying workbook, `bi-interview-production-plan-3yrs.xlsx`. It contains fictional monthly production data from January 2024 through December 2026 for six plants.

### `Plants`

One row per plant, with plant name, technology, region, and installed nameplate capacity in MW. Capacity is rated power, not monthly energy.

### `MonthlyProduction`

Monthly actual and planned MWh by plant. The expected grain is one row per plant per month.

A `ReadMe` sheet describes the workbook and fields. All data is synthetic and does not represent Axpo operations.

### Capacity Calculation for the Optional Challenge

For the optional extra challenge, estimate theoretical maximum energy for the selected period from installed capacity and the number of hours in that period:

```text
Theoretical Capacity (MWh) = Installed Capacity (MW) × Hours in Period
```

Calculate theoretical capacity for each plant-month and sum those values for the selected plants and months. Then divide total actual MWh by total theoretical capacity MWh; do not average monthly or plant-level utilization percentages.

> **Important limitation:** No plant availability, maintenance, curtailment, or weather/resource data is supplied. This is a nameplate capacity utilization measure—not an estimate of achievable output or the same as performance against plan. State this limitation if you attempt the optional challenge.