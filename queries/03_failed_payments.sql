-- ======================================
-- Q3) Customers with failed payments (churn risk)
-- Business Question:
-- Which customers have failed payment attempts and how many?
-- ======================================

SELECT c.customer_id, c.full_name, c.email, COUNT(*) AS failed_payments
FROM customers c
JOIN subscriptions s ON s.customer_id = c.customer_id
JOIN payments p ON p.subscription_id = s.subscription_id
WHERE p.status = 'failed'
GROUP BY c.customer_id, c.full_name, c.email
ORDER BY failed_payments DESC;
