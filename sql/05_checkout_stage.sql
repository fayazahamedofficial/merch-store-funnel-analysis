-- Query: Sessions with at least one Checkout action, August 2016
-- Part of building the full funnel (Key Question 2: Leaky Bucket)

SELECT
  COUNT(DISTINCT visitId) AS sessions_checkouts
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2016*`,
  UNNEST(hits) AS hits
WHERE _TABLE_SUFFIX BETWEEN '0801' AND '0831'
  AND hits.eCommerceAction.action_type = '5';

-- Result: 2,162 sessions entered checkout (out of 74,759 total sessions)