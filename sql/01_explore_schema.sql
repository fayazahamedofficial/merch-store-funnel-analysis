-- Query 1: Total sessions on Aug 1, 2016
SELECT COUNT(*) AS total_sessions
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_20160801`;

-- Result: 1,711 total sessions

-- Query 2: Sessions that resulted in at least one transaction
SELECT COUNT(*) AS no_of_sessions
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_20160801`
WHERE totals.transactions IS NOT NULL;

-- Result: 34 sessions with a purchase