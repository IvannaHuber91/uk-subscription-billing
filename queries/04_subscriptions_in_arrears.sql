-- ======================================
-- Q4) Subscriptions in arrears
-- Business Question:
-- Which active subscriptions are overdue and have no successful payment recorded?
-- (LEFT JOIN + NULL pattern)
-- ======================================

SELECT s.subscription_id, c.full_name, s.next_bill_date
FROM subscriptions s
JOIN customers c ON c.customer_id = s.customer_id
LEFT JOIN payments p
  ON p.subscription_id = s.subscription_id
  AND p.payment_date = s.next_bill_date
  AND p.status = 'paid'
WHERE s.status = 'active'
  AND s.next_bill_date < CURDATE()
  AND p.payment_id IS NULL;
