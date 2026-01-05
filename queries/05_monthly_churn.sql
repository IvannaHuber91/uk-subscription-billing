-- ======================================
-- Q5) Monthly churn
-- Business Question:
-- How many subscriptions were cancelled per month?
-- ======================================

SELECT DATE_FORMAT(cancel_date, '%Y-%m') AS month,
       COUNT(*) AS cancelled_subscriptions
FROM subscriptions
WHERE cancel_date IS NOT NULL
GROUP BY DATE_FORMAT(cancel_date, '%Y-%m')
ORDER BY month;
