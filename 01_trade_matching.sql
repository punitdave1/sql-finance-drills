-- PostgreSQL: compare unique trade IDs across both sources.
-- Scope: all rows in the supplied batch; no implicit calendar-day filter.
SELECT COALESCE(t.trade_id,b.trade_id) AS trade_id,
       t.instrument, t.quantity AS internal_qty, b.quantity AS broker_qty,
       t.price AS internal_price, b.price AS broker_price,
       CASE WHEN t.trade_id IS NULL THEN 'Missing Internal'
            WHEN b.trade_id IS NULL THEN 'Missing Broker'
            WHEN t.quantity IS DISTINCT FROM b.quantity
             AND t.price IS DISTINCT FROM b.price THEN 'Quantity and Price Break'
            WHEN t.quantity IS DISTINCT FROM b.quantity THEN 'Quantity Break'
            WHEN t.price IS DISTINCT FROM b.price THEN 'Price Break'
            ELSE 'Matched' END AS match_status
FROM internal_trades t
FULL OUTER JOIN broker_confirms b ON t.trade_id=b.trade_id
ORDER BY trade_id;
