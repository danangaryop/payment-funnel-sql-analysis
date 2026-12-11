# Checkout Payment Funnel & Conversion Analysis (SQL Case Study)

## 📌 Overview
This repository demonstrates a data-driven product analytics framework used to monitor payment method performance, diagnose checkout friction, and prioritize product improvements across multiple payment rails (Virtual Accounts, Buy Now Pay Later / BNPL, E-Wallets, and Cards).

---

## 🎯 Key Questions Answered
1. **Payment Method Reliability:** Which payment rails have the highest success rates vs. technical failure rates?
2. **Checkout Drop-Off Diagnosis:** Where are users abandoning the payment flow before completion?
3. **New Payment Method Adoption:** How much daily transaction share is captured by newly integrated payment channels?

---

## 💡 Sample Product Insights & Decisions
* **Reducing BNPL Checkout Drop-Off:** Funnel analysis revealed high user abandonment on the BNPL selection screen due to unclear installment tenor availability. Surfacing eligible tenors upfront in the UI reduced checkout drop-off from **~25% to ~13%**.
* **Tracking New Virtual Account Rollout:** Daily transaction share queries tracked post-launch adoption of a newly integrated bank Virtual Account, verifying steady growth to **~10% of daily payment volume** within two months.
* **Proactive Failure Monitoring:** Automated daily/weekly aggregation queries isolate `USER_ABANDONED` vs. `GATEWAY_TIMEOUT` errors so engineering and product teams separate UX friction from partner API issues.

---

## 📂 Repository Structure
* `dummy_transactions.csv` – Synthetic checkout and payment transaction dataset.
* `analysis.sql` – Production-style SQL queries for conversion rate, drop-off funnel, and failure reason breakdown.
