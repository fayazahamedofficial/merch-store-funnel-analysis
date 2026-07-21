-- Reconstructing checkout funnel using pagePath instead of unreliable step field
-- Answers: where does checkout drop-off actually concentrate?

SELECT
  COUNT(DISTINCT CASE WHEN hits.page.pagePath = '/yourinfo.html' THEN visitId END) AS reached_your_info,
  COUNT(DISTINCT CASE WHEN hits.page.pagePath = '/payment.html' THEN visitId END) AS reached_payment,
  COUNT(DISTINCT CASE WHEN hits.page.pagePath = '/revieworder.html' THEN visitId END) AS reached_review_order,
  COUNT(DISTINCT CASE WHEN hits.eCommerceAction.action_type = '6' THEN visitId END) AS purchased
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2016*`,
  UNNEST(hits) AS hits
WHERE _TABLE_SUFFIX BETWEEN '0801' AND '0831';

-- Results: your_info=1530, payment=1972, review_order=1345, purchased=1144
-- FINDING: payment.html has MORE sessions than yourinfo.html, meaning some
-- checkout sessions skip directly to payment. Hypothesis tested: are these
-- disproportionately returning visitors (saved info)? Result: NOT confirmed
-- -- 353 new visitors vs 291 returning visitors skipped yourinfo.html, no
-- clear skew. Cause of the skip-ahead pattern remains unexplained; flagged
-- as an open question rather than forcing an unsupported conclusion.
-- Review Order -> Purchase shows the cleanest, most reliable drop:
-- 1345 -> 1144 = ~14.9% drop-off at the final confirmation step.