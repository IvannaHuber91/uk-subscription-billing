-- ======================================
-- Q1) Current MRR (active monthly subscriptions)
-- Business Question:
-- What is the current Monthly Recurring Revenue (MRR) from active monthly plans?
-- ======================================

SELECT ROUND(SUM(pl.price_gbp), 2) AS mrr_gbp
FROM subscriptions s
JOIN plans pl ON pl.plan_id = s.plan_id
WHERE s.status = 'active'
  AND pl.billing_period = 'monthly';