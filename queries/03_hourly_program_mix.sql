-- DuneSQL: hourly top-20 executing programs, window [{{start_date}}, {{end_date}}) UTC, exclusive end
-- Table: solana.instruction_calls (huge: date partition filter is mandatory)
WITH hourly AS (
  SELECT date_trunc('hour', block_time) AS hour_utc,
         executing_account AS program_id,
         COUNT(*) AS instruction_count,
         AVG(CASE WHEN is_inner THEN 1.0 ELSE 0.0 END) AS inner_share,
         AVG(CASE WHEN tx_success THEN 1.0 ELSE 0.0 END) AS tx_success_rate,
         approx_distinct(tx_signer) AS approx_distinct_signers
  FROM solana.instruction_calls
  WHERE block_date >= DATE '{{start_date}}' AND block_date < DATE '{{end_date}}'
  GROUP BY 1, 2
),
ranked AS (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY hour_utc ORDER BY instruction_count DESC) AS rn,
         SUM(instruction_count) OVER (PARTITION BY hour_utc) AS hour_total_instructions
  FROM hourly
)
SELECT hour_utc, program_id, instruction_count,
       instruction_count * 1.0 / hour_total_instructions AS instruction_share,
       inner_share, tx_success_rate, approx_distinct_signers, hour_total_instructions
FROM ranked WHERE rn <= 20
ORDER BY 1, instruction_count DESC
