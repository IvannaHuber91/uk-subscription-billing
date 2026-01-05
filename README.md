# UK Subscription Billing Database (MySQL)

## Project Overview
This project models a UK-based SaaS subscription billing system.
The goal is to design a realistic relational database and implement
business-focused SQL queries commonly used in subscription-based companies.

The project focuses on data integrity, correct relational modeling,
and analytical SQL rather than application code.

---

## Business Scenario
A SaaS company offers subscription plans (monthly and yearly) to customers.
Each customer can have one or more subscriptions, and each subscription
generates payment attempts that may succeed, fail, or remain pending.

The system must support:
- Revenue tracking (MRR)
- Detection of failed payments
- Identification of subscriptions in arrears
- Churn analysis

---

## Database Schema
The database consists of four core tables:

- **customers** – customer personal data
- **plans** – subscription plans and pricing
- **subscriptions** – contracts linking customers to plans
- **payments** – payment attempts and transactions

### Design principles
- InnoDB engine for transactional safety and referential integrity
- Primary and foreign keys to enforce relationships
- Indexes on frequently queried columns
- Separation of contracts (subscriptions) from transactions (payments)

---

## Key SQL Concepts Demonstrated
- INNER JOIN and LEFT JOIN
- NULL handling in LEFT JOIN scenarios
- GROUP BY with aggregate functions
- Business-driven filtering
- Composite indexes for performance
- ENUM usage for controlled status values

---

## Business Questions Answered
- What is the current Monthly Recurring Revenue (MRR)?
- Which plans generate the most collected revenue?
- Which customers have failed payment attempts?
- Which subscriptions are in arrears?
- How many subscriptions are cancelled per month?
- Which subscriptions have no payments yet?

---

## Project Structure
```text
uk-subscription-billing/
│
├── schema/
│   └── create_tables.sql
│
├── data/
│   └── insert_sample_data.sql
│
├── queries/
│   ├── 01_mrr.sql
│   ├── 02_revenue_per_plan.sql
│   ├── 03_failed_payments.sql
│   ├── 04_subscriptions_in_arrears.sql
│   ├── 05_monthly_churn.sql
│   └── 06_zero_payments_yet.sql
│
└── README.md
