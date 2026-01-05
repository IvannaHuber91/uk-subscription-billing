-- ======================================
-- UK Subscription Billing Database
-- Sample data (INSERT)
-- ======================================

-- Optional reset (run only if tables already contain data)
-- WARNING: This will delete existing records.
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE payments;
TRUNCATE TABLE subscriptions;
TRUNCATE TABLE plans;
TRUNCATE TABLE customers;
SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO customers (full_name, email, country) VALUES
('James Carter', 'james.carter@example.com', 'GB'),
('Emily Watson', 'emily.watson@example.com', 'GB'),
('Aisha Khan', 'aisha.khan@example.com', 'GB'),
('Liam O''Connor', 'liam.oconnor@example.com', 'IE'),
('Marco Rossi', 'marco.rossi@example.com', 'IT'),
('Kate James ', 'jameskate@gmail.com ', 'GB');

INSERT INTO plans (plan_name, billing_period, price_gbp) VALUES
('Starter', 'monthly', 19.99),
('Pro', 'monthly', 49.99),
('Business', 'monthly', 99.99),
('Pro', 'yearly', 499.00);

INSERT INTO subscriptions
(customer_id, plan_id, status, start_date, cancel_date, next_bill_date) VALUES
(1, 2, 'active',   '2025-11-01', NULL,        '2026-01-10'),
(2, 1, 'active',   '2025-12-05', NULL,        '2026-01-05'),
(3, 2, 'paused',   '2025-10-10', NULL,        '2026-01-10'),
(4, 3, 'active',   '2025-09-01', NULL,        '2026-01-01'),
(5, 1, 'cancelled','2025-08-01', '2025-12-15','2025-12-01'),
(6, 2, 'active',   '2025-12-20', NULL,        '2026-01-20');

INSERT INTO payments
(subscription_id, payment_date, amount_gbp, status, provider, provider_ref) VALUES
(1, '2025-12-10', 49.99, 'paid',    'stripe', 'pi_1001'),
(1, '2026-01-10', 49.99, 'pending', 'stripe', 'pi_1002'),
(2, '2026-01-05', 19.99, 'failed',  'stripe', 'pi_1003'),
(4, '2026-01-01', 99.99, 'paid',    'paypal', 'pp_2001'),
(6, '2026-01-20', 49.99, 'paid',    'stripe', 'pi_1004');
