-- 1. Payment Method Performance: Success Rate, Failure Rate, and Drop-Off Rate
SELECT 
    payment_method,
    COUNT(*) AS total_initiated,
    SUM(CASE WHEN status = 'SUCCESS' THEN 1 ELSE 0 END) AS total_success,
    SUM(CASE WHEN status = 'FAILED' THEN 1 ELSE 0 END) AS total_failed,
    SUM(CASE WHEN status = 'DROPPED_OFF' THEN 1 ELSE 0 END) AS total_dropped_off,
    ROUND(100.0 * SUM(CASE WHEN status = 'SUCCESS' THEN 1 ELSE 0 END) / COUNT(*), 2) AS success_rate_pct,
    ROUND(100.0 * SUM(CASE WHEN status = 'DROPPED_OFF' THEN 1 ELSE 0 END) / COUNT(*), 2) AS drop_off_rate_pct
FROM checkout_transactions
GROUP BY payment_method
ORDER BY total_initiated DESC;

-- 2. Daily Transaction Volume & Share by Payment Method (Tracking New Rail Adoption)
WITH daily_totals AS (
    SELECT 
        DATE(created_at) AS txn_date,
        COUNT(*) AS daily_success_count
    FROM checkout_transactions
    WHERE status = 'SUCCESS'
    GROUP BY DATE(created_at)
)
SELECT 
    DATE(t.created_at) AS txn_date,
    t.payment_method,
    COUNT(*) AS method_success_count,
    ROUND(100.0 * COUNT(*) / d.daily_success_count, 2) AS daily_share_pct
FROM checkout_transactions t
JOIN daily_totals d ON DATE(t.created_at) = d.txn_date
WHERE t.status = 'SUCCESS'
GROUP BY DATE(t.created_at), t.payment_method, d.daily_success_count
ORDER BY txn_date ASC, daily_share_pct DESC;

-- 3. Root-Cause Breakdown for Non-Completed Checkouts (UX Friction vs. Technical Error)
SELECT 
    payment_method,
    status,
    failure_reason,
    COUNT(*) AS incident_count
FROM checkout_transactions
WHERE status IN ('FAILED', 'DROPPED_OFF')
GROUP BY payment_method, status, failure_reason
ORDER BY incident_count DESC;
