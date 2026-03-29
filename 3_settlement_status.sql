-- Settlement Status Summary: Daily settlement dashboard by asset class
-- Use case: T+2 settlement monitoring, failed trade tracking

SELECT
    asset_class,
    COUNT(*) AS total_trades,
    SUM(CASE WHEN settlement_status = 'Settled' THEN 1 ELSE 0 END) AS settled,
    SUM(CASE WHEN settlement_status = 'Pending' THEN 1 ELSE 0 END) AS pending,
    SUM(CASE WHEN settlement_status = 'Failed' THEN 1 ELSE 0 END) AS failed,
    ROUND(
        SUM(CASE WHEN settlement_status = 'Settled' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS settlement_rate_pct
FROM settlements
WHERE settlement_date = CURRENT_DATE
GROUP BY asset_class
ORDER BY failed DESC;
