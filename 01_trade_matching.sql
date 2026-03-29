-- Trade Matching: Identify unmatched trades between internal records and broker confirms
-- Use case: T+1 reconciliation in Listed Derivatives

SELECT 
    t.trade_id,
    t.instrument,
    t.quantity AS internal_qty,
    b.quantity AS broker_qty,
    t.price AS internal_price,
    b.price AS broker_price,
    CASE 
        WHEN t.quantity != b.quantity THEN 'Quantity Break'
        WHEN t.price != b.price THEN 'Price Break'
        ELSE 'Matched'
    END AS match_status
FROM internal_trades t
LEFT JOIN broker_confirms b ON t.trade_id = b.trade_id
WHERE t.trade_date = CURRENT_DATE - 1  -- Yesterday's trades (T+1)
ORDER BY match_status DESC;
