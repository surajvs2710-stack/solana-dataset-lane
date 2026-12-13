-- DuneSQL: hourly Solana network aggregates, window [{{start_date}}, {{end_date}}) UTC, exclusive end
-- Tables: solana.transactions (vote tx excluded), solana.blocks
WITH tx AS (
  SELECT date_trunc('hour', block_time) AS hour_utc,
         COUNT(*) AS tx_count,
         AVG(CASE WHEN success THEN 1.0 ELSE 0.0 END) AS success_rate,
         SUM(fee) / 1e9 AS fees_sol,
         AVG(fee) AS avg_fee_lamports,
         approx_percentile(fee, 0.5) AS p50_fee_lamports,
         SUM(compute_units_consumed) AS compute_units,
         AVG(compute_units_consumed) AS avg_compute_units_per_tx,
         approx_distinct(signer) AS approx_active_signers
  FROM solana.transactions
  WHERE block_date >= DATE '{{start_date}}' AND block_date < DATE '{{end_date}}'
  GROUP BY 1
),
blk AS (
  SELECT date_trunc('hour', time) AS hour_utc,
         COUNT(*) AS blocks,
         SUM(total_non_vote_transactions) AS non_vote_tx,
         SUM(failed_non_vote_transactions) AS failed_non_vote_tx,
         AVG(total_non_vote_transactions) AS avg_non_vote_tx_per_block,
         MAX(slot) - MIN(slot) AS slot_span
  FROM solana.blocks
  WHERE date >= DATE '{{start_date}}' AND date < DATE '{{start_date}}'
  GROUP BY 1
)
SELECT tx.hour_utc, tx.tx_count, tx.success_rate, tx.fees_sol,
       tx.avg_fee_lamports, tx.p50_fee_lamports, tx.compute_units,
       tx.avg_compute_units_per_tx, tx.approx_active_signers,
       blk.blocks, blk.non_vote_tx, blk.failed_non_vote_tx,
       blk.avg_non_vote_tx_per_block, blk.slot_span
FROM tx LEFT JOIN blk ON blk.hour_utc = tx.hour_utc
ORDER BY 1
