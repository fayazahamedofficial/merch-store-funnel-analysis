-- Financial Impact Calculation (Key Question 4)
-- Note: This is arithmetic based on prior query results, not a single SQL query,
-- since it combines funnel drop-off numbers with AOV.

-- Inputs:
-- Sessions lost at Add to Cart -> Checkout stage: 3,250 (5,412 - 2,162)
-- Assumed recovery rate: 10%
-- Checkout -> Purchase conversion rate: 47.1% (1,144 / 2,162)
-- Average Order Value: $124.63

-- Calculation:
-- Recovered sessions = 3,250 * 0.10 = 325
-- Recovered purchases = 325 * 0.471 = ~153
-- Recovered revenue = 153 * $124.63 = $19,077.74 (~$19,078/month)

-- Result: Recovering 10% of Add to Cart -> Checkout drop-off could generate
-- an estimated $19,078 in additional monthly revenue.
-- Annualized (illustrative, assumes August pattern holds): ~$228,900/year