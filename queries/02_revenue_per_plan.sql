-- ======================================
-- Q2) Revenue per plan (paid payments only)
-- Business Question:
-- Which plans generate the most collected revenue (paid payments)?
-- ======================================

SELECT pl.plan_name, pl.billing_period, ROUND(SUM(p.amount_gbp), 2) AS revenue_gbp
FROM payments p
JOIN subscriptions s ON s.subscription_id = p.subscription_id
JOIN plans pl ON pl.plan_id = s.plan_id
WHERE p.status = 'paid'
GROUP BY pl.plan_name, pl.billing_period
ORDER BY revenue_gbp DESC;
