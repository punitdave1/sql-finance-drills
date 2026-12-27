# SQL Finance Analytics — Post-Trade Controls

Independent PostgreSQL case study by Punit Dave. Demonstrates bilateral trade matching, exception aging and settlement performance using synthetic data.

## Run locally

Create a fresh PostgreSQL database named finance_drills. From the repository directory run:

```bash
psql -d finance_drills -v ON_ERROR_STOP=1 -f 00_setup.sql
psql -d finance_drills -v ON_ERROR_STOP=1 -f 01_trade_matching.sql
psql -d finance_drills -v ON_ERROR_STOP=1 -f 02_aging_breaks.sql
psql -d finance_drills -v ON_ERROR_STOP=1 -f 3_settlement_status.sql
```

Setup is intended for a fresh database, not repeated execution. Run the queries on the same database date as setup for the settlement example.

| Query | Business purpose | Expected sample output |
|---|---|---|
| [Trade matching](01_trade_matching.sql) | Detect missing confirmations and economic discrepancies | T1 matched; T2 quantity; T3 price; T4 both; T5 missing broker; T6 missing internal |
| [Aging](02_aging_breaks.sql) | Prioritize open breaks | T4 95 days; T3 45; T2 15 |
| [Settlement](3_settlement_status.sql) | Monitor daily completion by asset class | Futures 33.33%; Options 100% |

## Controls and limitations

Primary keys prevent duplicate trade IDs within each source. NOT NULL and CHECK constraints reject invalid quantities, prices and statuses. FULL OUTER JOIN retains missing records from either side. The matching query assumes a preselected batch and compares exact quantity and price, not instrument, currency or dates. Production systems require agreed matching keys, tolerances, business calendars and audit trails.

## Interview preparation

- Why FULL OUTER JOIN? To retain unmatched records on both sides.
- Why constraints? To prevent ambiguous matching and invalid inputs.
- Why aging buckets? To prioritize investigation and escalation.
- How is settlement rate calculated? Settled trades divided by all trades due that day, by asset class.

Expected results are derived from the synthetic fixtures; PostgreSQL execution has not yet been verified. No employer data or production impact is claimed.

Related flagship project: [ReconX](https://github.com/punitdave1/ReconX-Intelligent-Trade-Reconciliation).
