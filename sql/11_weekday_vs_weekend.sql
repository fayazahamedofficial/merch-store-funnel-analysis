-- Query: Conversion rate by weekday vs weekend, August 2016
-- New analysis angle: does timing affect conversion?

SELECT
  CASE
    WHEN FORMAT_DATE('%A', PARSE_DATE('%Y%m%d', date)) IN ('Saturday', 'Sunday')
    THEN 'Weekend'
    ELSE 'Weekday'
  END AS day_type,
  COUNT(DISTINCT visitId) AS total_sessions,
  COUNTIF(totals.transactions IS NOT NULL) AS purchases,
  ROUND(COUNTIF(totals.transactions IS NOT NULL) / COUNT(DISTINCT visitId) * 100, 2) AS conversion_rate_pct
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2016*`
WHERE _TABLE_SUFFIX BETWEEN '0801' AND '0831'
GROUP BY day_type;

-- Results:
-- Weekday: 60,230 sessions | 999 purchases | 1.66% conversion rate
-- Weekend: 13,284 sessions | 146 purchases | 1.10% conversion rate

-- FINDING: Weekend conversion is ~34% lower than weekday conversion.
-- Worth noting: weekend traffic volume is also much lower (13,284 vs 60,230),
-- suggesting fewer, less purchase-intent visitors on weekends -- possibly
-- casual/personal browsing vs weekday work-related browsing (B2B-style
-- merchandise purchases, e.g. team swag, may skew toward weekday buyers).