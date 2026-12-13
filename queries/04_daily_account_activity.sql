-- DuneSQL: DAILY account activity aggregates (table too large for hourly), window [{{start_date}}, {{end_date}}) UTC
-- Table: solana.account_activity. Use prior-day value only when joining to hourly snapshots.
SELECT block_date AS day_utc,
       approx_distinct(address) AS approx_active_addresses,
       COUNT(*) AS account_activity_rows,
       SUM(CASE WHEN signed THEN 1 ELSE 0 END) AS signed_rows,
       SUM(CASE WHEN writable THEN 1 ELSE 0 END) AS writable_rows,
       SUM(ABS(balance_change)) / 1e9 AS gross_sol_balance_change,
       AVG(CASE WHEN tx_success THEN 1.0 ELSE 0.0 END) AS tx_success_rate
FROM solana.account_activity
WHERE block_date >= DATE '{{start_date}}' AND block_date < DATE '{{end_date}}'
GROUP BY 1
ORDER BY 1
