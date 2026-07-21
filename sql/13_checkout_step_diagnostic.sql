-- Diagnostic: attempt to isolate exact checkout step causing highest drop-off
-- Result: step tracking is unreliable in this dataset (step 2 > step 1),
-- so this could not be used to pinpoint a specific failure point.

SELECT
  device.deviceCategory,
  hits.eCommerceAction.step,
  COUNT(DISTINCT visitId) AS sessions
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2016*`,
  UNNEST(hits) AS hits
WHERE _TABLE_SUFFIX BETWEEN '0801' AND '0831'
  AND hits.eCommerceAction.action_type = '5'
GROUP BY device.deviceCategory, hits.eCommerceAction.step
ORDER BY device.deviceCategory, hits.eCommerceAction.step;

-- FINDING: step 2 shows more sessions than step 1 for every device (e.g.
-- desktop: step1=1473, step2=1753, step3=1237). This is logically impossible
-- in a true sequential funnel, indicating this dataset's checkout-step
-- tracking is not reliable enough to identify a specific failure point.
-- Documented as a genuine data limitation rather than forced into a
-- conclusion the data doesn't support.