-- Query: Overall conversion rate for August 2016 (project scope)
-- Answers Key Question 1: What % of sessions result in a completed purchase?

SELECT
  COUNT(*) AS total_sessions,
  COUNTIF(totals.transactions IS NOT NULL) AS purchase_sessions,
  ROUND(COUNTIF(totals.transactions IS NOT NULL) / COUNT(*) * 100, 2) AS conversion_rate_pct
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2016*`
WHERE _TABLE_SUFFIX BETWEEN '0801' AND '0831';

-- Result: 74,759 total sessions, 1,145 purchase sessions, 1.53% conversion rate