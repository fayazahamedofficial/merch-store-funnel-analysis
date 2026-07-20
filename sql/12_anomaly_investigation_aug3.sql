-- Investigation: Zero purchases on Aug 3, 2016 despite normal traffic
-- Triggered by anomaly spotted in weekday/weekend time trend analysis

SELECT
  COUNT(DISTINCT visitId) AS total_sessions,
  COUNT(DISTINCT CASE WHEN hits.eCommerceAction.action_type = '2' THEN visitId END) AS product_views,
  COUNT(DISTINCT CASE WHEN hits.eCommerceAction.action_type = '3' THEN visitId END) AS add_to_cart,
  COUNT(DISTINCT CASE WHEN hits.eCommerceAction.action_type = '5' THEN visitId END) AS checkouts,
  COUNT(DISTINCT CASE WHEN hits.eCommerceAction.action_type = '6' THEN visitId END) AS purchases
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2016*`,
  UNNEST(hits) AS hits
WHERE _TABLE_SUFFIX = '0803';

-- Result: 2,849 sessions, 562 product views, 223 add to cart, 88 checkouts,
-- 0 purchases.

-- FINDING: Traffic and funnel progression through checkout were normal for
-- Aug 3 (88 sessions reached checkout, comparable to surrounding days).
-- However, 0 of those 88 converted to a purchase -- compared to an overall
-- checkout-to-purchase rate of ~47% on a typical day. This pattern (normal
-- funnel progression, complete failure at the final step) is consistent
-- with a checkout/payment system outage or bug specific to that day, though
-- the exact cause cannot be confirmed from this dataset alone. Flagged as
-- a known anomaly and data limitation rather than included in headline
-- funnel percentages without this caveat.