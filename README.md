# Merchandise Store Funnel Analysis

**A full Ask → Prepare → Process → Analyze → Share → Act analysis of the Google Merchandise Store's e-commerce funnel, built entirely on Google's own public BigQuery dataset.**

📄 **[Read the Executive Summary](./executive_summary.md)** — the full findings and recommendations, in ~2 minutes
📊 **[View the Visualization Notebook](./notebooks/funnel_analysis_dashboard.ipynb)** — charts with explanations
🗂️ **[Browse the SQL](./sql)** — every query, commented, in the order it was built

---

## Business Problem

The Google Merchandise Store is an online e-commerce site where most visitors browse but don't buy — a common pattern in e-commerce. This project set out to answer four questions:

1. **Conversion Rate** — What percentage of sessions result in a completed purchase?
2. **Leaky Bucket** — At which funnel stage do we lose the most potential customers?
3. **Device Breakdown** — Does that drop-off pattern differ by device type?
4. **Financial Impact** — If we reduced drop-off at the worst stage by 10%, how much revenue could we recover?

## Headline Findings

| Question | Answer |
|---|---|
| Overall conversion rate | **1.53%** |
| Biggest actionable leak | **Add to Cart → Checkout (60.1% drop-off)** |
| Weakest device | **Mobile** — 0.45% conversion vs. Desktop's 1.78%; 81.3% cart-to-checkout drop-off |
| Weekday vs. weekend | **1.66% vs. 1.10%** conversion |
| Most reliable checkout signal | **Review Order → Purchase, ~14.9% drop** (found by reconstructing checkout via page path, after GA's own `step` field proved unreliable) |
| Estimated recoverable revenue | **~$19,078/month** from a 10% improvement at the cart→checkout stage |

Full reasoning, confidence levels, limitations, and prioritized recommendations are in the [Executive Summary](./executive_summary.md).

## Data Source

Google's public BigQuery dataset: `bigquery-public-data.google_analytics_sample`
Scope: August 2016 (one month), Google Merchandise Store e-commerce sessions

## Tools Used

- **BigQuery / SQL** — all analysis, including `UNNEST()` on nested/repeated fields, wildcard tables with `_TABLE_SUFFIX`, conditional aggregation (`COUNTIF`, `COUNT(DISTINCT CASE WHEN...)`), and `UNION ALL` for reshaping
- **Python (matplotlib)** — visualization, in a documented Jupyter notebook
- **Git/GitHub** — version-controlled analysis, with every query saved and committed individually

## Repository Structure

```
├── executive_summary.md        # Full findings, recommendations, and limitations
├── README.md                   # This file
├── sql/                        # All queries, in build order, with inline comments
│   ├── 01_explore_schema.sql
│   ├── 02_conversion_rate.sql
│   ├── ...
│   └── 14_checkout_pagepath_funnel.sql
├── notebooks/
│   └── funnel_analysis_dashboard.ipynb   # Visualized findings with explanations
└── data/
    ├── funnel_results.csv
    └── device_breakdown.csv
```

## Methodology Highlights

- Built a multi-stage funnel (Product View → Add to Cart → Checkout → Purchase) from nested, repeated GA360 session data using `UNNEST()`
- Diagnosed and documented a real data-quality issue (GA's `eCommerceAction.step` field returning illogical values) and **found a working alternative** by reconstructing checkout sequence from `pagePath`
- Investigated and documented a single-day anomaly (zero purchases on Aug 3rd despite normal traffic reaching checkout)
- Tested a hypothesis about returning-visitor checkout behavior — and reported honestly when the data didn't support it
- Every recommendation in the executive summary is labeled with its confidence level, distinguishing data-confirmed patterns from informed hypotheses

## Status

✅ Complete — Ask through Act, with a documented, honest analytical process throughout.