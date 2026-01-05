-- ======================================
-- Q6) Subscriptions with zero payments yet
-- Business Question:
-- Which subscriptions have no payment records at all?
-- (LEFT JOIN + NULL pattern)
-- ======================================

SELECT s.subscription_id, c.full_name, s.start_date
FROM subscriptions s
JOIN customers c ON c.customer_id = s.customer_id
LEFT JOIN payments p ON p.subscription_id = s.subscription_id
WHERE p.payment_id IS NULL;
