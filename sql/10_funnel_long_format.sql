-- Query: Full funnel in "long" format (one row per stage) for Tableau export
-- Same underlying logic as 06_full_funnel.sql, reshaped using UNION ALL
-- for easier charting

SELECT 'Total Sessions' AS stage, COUNT(DISTINCT visitId) AS sessions, 1 AS stage_order
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2016*`,
  UNNEST(hits) AS hits
WHERE _TABLE_SUFFIX BETWEEN '0801' AND '0831'

UNION ALL

SELECT 'Product View' AS stage, COUNT(DISTINCT visitId) AS sessions, 2 AS stage_order
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2016*`,
  UNNEST(hits) AS hits
WHERE _TABLE_SUFFIX BETWEEN '0801' AND '0831'
  AND hits.eCommerceAction.action_type = '2'

UNION ALL

SELECT 'Add to Cart' AS stage, COUNT(DISTINCT visitId) AS sessions, 3 AS stage_order
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2016*`,
  UNNEST(hits) AS hits
WHERE _TABLE_SUFFIX BETWEEN '0801' AND '0831'
  AND hits.eCommerceAction.action_type = '3'

UNION ALL

SELECT 'Checkout' AS stage, COUNT(DISTINCT visitId) AS sessions, 4 AS stage_order
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2016*`,
  UNNEST(hits) AS hits
WHERE _TABLE_SUFFIX BETWEEN '0801' AND '0831'
  AND hits.eCommerceAction.action_type = '5'

UNION ALL

SELECT 'Purchase' AS stage, COUNT(DISTINCT visitId) AS sessions, 5 AS stage_order
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2016*`,
  UNNEST(hits) AS hits
WHERE _TABLE_SUFFIX BETWEEN '0801' AND '0831'
  AND hits.eCommerceAction.action_type = '6'

ORDER BY stage_order;

-- Result (long format for visualization):
-- Total Sessions: 73,494
-- Product View:   14,177
-- Add to Cart:     5,412
-- Checkout:        2,162
-- Purchase:        1,144