-- Query: Full funnel (Product View → Add to Cart → Checkout → Purchase), August 2016
-- Answers Key Question 2: The Leaky Bucket

SELECT
  COUNT(DISTINCT visitId) AS total_sessions,
  COUNT(DISTINCT CASE WHEN hits.eCommerceAction.action_type = '2' THEN visitId END) AS product_views,
  COUNT(DISTINCT CASE WHEN hits.eCommerceAction.action_type = '3' THEN visitId END) AS add_to_cart,
  COUNT(DISTINCT CASE WHEN hits.eCommerceAction.action_type = '5' THEN visitId END) AS checkouts,
  COUNT(DISTINCT CASE WHEN hits.eCommerceAction.action_type = '6' THEN visitId END) AS purchases
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2016*`,
  UNNEST(hits) AS hits
WHERE _TABLE_SUFFIX BETWEEN '0801' AND '0831';

-- Results:
-- total_sessions: 73,494 (sessions with at least 1 recorded hit)
-- product_views:  14,177
-- add_to_cart:     5,412
-- checkouts:       2,162
-- purchases:       1,144

-- Data quality note: Overall August total sessions = 74,759 (from ga_sessions
-- table directly, no UNNEST). The 1,265-session difference (74,759 - 73,494)
-- represents sessions with an empty/null hits array, which are necessarily
-- excluded once UNNEST(hits) is applied, since UNNEST produces zero rows for
-- an empty array.