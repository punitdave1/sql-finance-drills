-- Aging Analysis: Classify reconciliation breaks by age bucket
-- Use case: Aged items management, escalation workflow

SELECT
    trade_id,
    instrument,
    break_amount,
    break_date,
    CURRENT_DATE - break_date AS days_open,
    CASE
        WHEN CURRENT_DATE - break_date <= 30 THEN '0-30 Days'
        WHEN CURRENT_DATE - break_date <= 60 THEN '31-60 Days'
        WHEN CURRENT_DATE - break_date <= 90 THEN '61-90 Days'
        ELSE '90+ Days (Escalate)'
    END AS aging_bucket
FROM reconciliation_breaks
WHERE status = 'Open'
ORDER BY days_open DESC;
