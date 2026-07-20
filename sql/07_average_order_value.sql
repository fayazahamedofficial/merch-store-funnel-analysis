-- Query: Average Order Value (AOV), August 2016
-- Needed for Key Question 4: Financial Impact of reducing drop-off

SELECT
  ROUND(SUM(totals.transactionRevenue) / SUM(totals.transactions) / 1000000, 2) AS avg_order_value
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2016*`
WHERE _TABLE_SUFFIX BETWEEN '0801' AND '0831'
  AND totals.transactions IS NOT NULL;

-- Result: $124.63 average order value
-- Note: transactionRevenue is stored in micros (millionths of a currency unit)
-- by Google Analytics, so we divide by 1,000,000 to get actual dollar value.