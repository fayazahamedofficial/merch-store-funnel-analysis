-- Query: Funnel broken down by device category, August 2016
-- Answers Phase 2 Question: Does drop-off differ by device?

SELECT
  device.deviceCategory,
  COUNT(DISTINCT visitId) AS total_sessions,
  COUNT(DISTINCT CASE WHEN hits.eCommerceAction.action_type = '2' THEN visitId END) AS product_views,
  COUNT(DISTINCT CASE WHEN hits.eCommerceAction.action_type = '3' THEN visitId END) AS add_to_cart,
  COUNT(DISTINCT CASE WHEN hits.eCommerceAction.action_type = '5' THEN visitId END) AS checkouts,
  COUNT(DISTINCT CASE WHEN hits.eCommerceAction.action_type = '6' THEN visitId END) AS purchases
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2016*`,
  UNNEST(hits) AS hits
WHERE _TABLE_SUFFIX BETWEEN '0801' AND '0831'
GROUP BY device.deviceCategory;

-- Results:
-- Desktop: 59,921 sessions | 1.78% conversion rate | 57.3% cart-to-checkout drop-off
-- Mobile:  12,012 sessions | 0.45% conversion rate | 81.3% cart-to-checkout drop-off (WORST)
-- Tablet:   1,898 sessions | 1.11% conversion rate | 65.8% cart-to-checkout drop-off

-- KEY FINDING: Mobile has both the lowest overall conversion rate AND the
-- highest drop-off at the Add to Cart -> Checkout stage, suggesting a
-- mobile-specific checkout UX problem is a major contributor to lost sales.