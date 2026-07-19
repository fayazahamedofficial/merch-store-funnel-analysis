-- Query: Overall conversion rate for Aug 1, 2016
-- Answers Key Question 1: What % of sessions result in a completed purchase?

SELECT
  COUNT(*) AS total_sessions,
  COUNTIF(totals.transactions IS NOT NULL) AS purchase_sessions,
  ROUND(COUNTIF(totals.transactions IS NOT NULL) / COUNT(*) * 100, 2) AS conversion_rate_pct
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_20160801`;

-- Result: 1,711 total sessions, 34 purchase sessions, 1.99% conversion rate