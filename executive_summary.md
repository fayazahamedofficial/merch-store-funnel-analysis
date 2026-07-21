# Executive Summary: Google Merchandise Store Funnel Analysis

**Author:** Fayaz Ahamed
**Data source:** `bigquery-public-data.google_analytics_sample` (Google Cloud public dataset)
**Scope:** August 2016, Google Merchandise Store e-commerce sessions
**Tools:** BigQuery (SQL), Tableau Public

---

## Business Problem

Like most e-commerce sites, the Google Merchandise Store sees the majority of visitors browse without buying. This analysis set out to answer four questions:

1. **Conversion Rate** — What percentage of sessions result in a purchase?
2. **Leaky Bucket** — At which funnel stage do we lose the most potential customers?
3. **Device Breakdown** — Does drop-off differ by device type?
4. **Financial Impact** — What would a 10% improvement at the worst stage be worth?

---

## Key Findings

### 1. Conversion rate is low, but not unusual for e-commerce

Only **1.53%** of the 74,759 sessions in August 2016 resulted in a completed purchase (1,145 purchases). This is within a plausible range for e-commerce broadly, but it means over 98% of visitor traffic is currently generating no direct revenue.

### 2. The biggest actionable leak is Add to Cart → Checkout

| Stage | Sessions | Drop-off from previous stage |
|---|---|---|
| Total Sessions | 73,494 | — |
| Product View | 14,177 | 80.7% |
| Add to Cart | 5,412 | 61.8% |
| **Checkout** | **2,162** | **60.1%** |
| Purchase | 1,144 | 47.1% |

While the largest raw drop-off happens before a product is even viewed, that stage reflects normal top-of-funnel browsing behavior. The more actionable finding is that **60% of sessions that added a product to cart never began checkout** — these are visitors who had already shown clear buying intent, making this the highest-value stage to fix.

### 3. Mobile is the weakest-performing device by a wide margin

| Device | Sessions | Conversion Rate | Cart → Checkout Drop-off |
|---|---|---|---|
| Desktop | 59,921 | 1.78% | 57.3% |
| Tablet | 1,898 | 1.11% | 65.8% |
| **Mobile** | **12,012** | **0.45%** | **81.3%** |

Mobile sessions convert at roughly **one-quarter the rate of desktop**, and mobile users abandon between cart and checkout at a notably higher rate than desktop or tablet users. Since mobile traffic is not small (16% of all sessions), this points to a mobile-specific checkout experience problem rather than simply lower-intent mobile traffic.

### 4. Weekday sessions convert better than weekend sessions

| Day Type | Sessions | Conversion Rate |
|---|---|---|
| Weekday | 60,230 | 1.66% |
| Weekend | 13,284 | 1.10% |

Weekend conversion is about a third lower than weekday conversion, alongside meaningfully lower weekend traffic volume — consistent with merchandise purchases skewing toward weekday, work-related buying occasions.

### 5. Data anomaly: August 3rd checkout failure

On August 3rd, 88 sessions reached checkout with normal funnel progression up to that point — but **zero converted to a purchase**, versus a typical ~47% checkout-to-purchase rate. This isolated, single-day failure is consistent with a checkout or payment system outage, though the exact cause cannot be confirmed from this dataset alone. Flagged here as a known data limitation.

---

### 6. Root-cause attempt: checkout step-level tracking is unreliable in this dataset

To push beyond "checkout has high drop-off" toward a specific failure point, checkout sessions were broken down by their recorded `step` value (step 1, 2, 3) per device. The result was inconsistent — step 2 showed *more* sessions than step 1 across every device, which is not possible in a true sequential funnel (a user cannot reach step 2 without first reaching step 1).

This indicates the checkout-step tracking in this dataset is not reliable enough to identify which specific screen (e.g., shipping info vs. payment) causes the highest abandonment. This is a genuine limitation of the dataset, not a gap in the analysis: pinpointing the exact failure step would require better-instrumented data, such as session recordings or a production analytics setup with verified step tracking — data this public sample dataset does not reliably provide.

---

## Financial Impact

Using an average order value of **$124.63**, recovering just **10%** of the Add to Cart → Checkout drop-off (325 additional sessions reaching checkout) would translate to approximately **153 additional purchases** and an estimated **$19,078 in additional monthly revenue** — roughly **$228,900 annualized**, assuming August's pattern holds year-round.

---

## Recommendations

Recommendations below are ordered by strength of evidence, not just potential impact — each is labeled with the confidence behind it.

1. **Prioritize a mobile checkout UX audit. (High confidence)** This is the strongest finding in the analysis: two independent metrics — lowest overall conversion rate (0.45%) and highest cart-to-checkout abandonment (81.3%) — point the same direction, on a device representing 16% of all traffic. This is the single highest-leverage, most defensible fix identified here.
2. **Audit checkout-stage friction more broadly, using better-instrumented tooling. (Medium confidence)** Even on desktop, 57% of cart-holders abandon before reaching checkout — a real, data-confirmed pattern. An attempt was made to isolate the exact checkout step responsible (shipping info vs. payment vs. review), but this dataset's step-level tracking proved unreliable (see Finding 6). Recommend a UX audit using session-recording tools (e.g., Hotjar, FullStory) or a production analytics setup with verified checkout-step tracking to identify the precise point of failure — this dataset has reached its diagnostic limit on this specific question.
3. **Confirm checkout monitoring and alerting exists. (Medium confidence, different audience)** The August 3rd finding — 88 sessions reached checkout with zero completing a purchase — suggests a possible outage or bug. This is best routed to engineering/ops as a reliability question, separate from the growth-focused recommendations above.
4. **Open question: does weekend conversion respond to promotions? (Low confidence — flagged, not recommended)** Weekend conversion is measurably lower than weekday, but this analysis does not identify a cause. A promotion is one plausible response worth testing, but it is a guess, not a data-backed prescription, and shouldn't be prioritized ahead of items 1–3.

---

## Limitations & Assumptions

- Analysis is scoped to **August 2016 only**; seasonal patterns (holidays, back-to-school, etc.) are not accounted for and results may not generalize to other months.
- Financial impact estimates assume the observed Checkout → Purchase conversion rate would hold for recovered sessions, which may not be true if the underlying cause of drop-off differs for those users.
- 1,265 sessions (of 74,759) had no recorded hit-level data and were excluded from funnel-stage calculations; this is a known data completeness gap, not a behavioral finding.
- The root cause of the August 3rd anomaly is inferred from data patterns, not confirmed via external incident records.

---

## Methodology

Full SQL query files, with inline comments and result annotations, are available in the [`/sql`](./sql) folder of this repository, covering schema exploration, conversion rate calculation, the multi-stage funnel (built using `UNNEST()` on repeated fields), device and time-based breakdowns, financial impact modeling, and anomaly investigation.
