-- DuneSQL: hourly DEX volume by project (top-10 projects/hour), window [{{start_date}}, {{end_date}}) UTC
WITH hourly AS (
  SELECT date_trunc('hour', block_time) AS hour_utc, project,
         COUNT(*) AS trade_count, SUM(amount_usd) AS volume_usd,
         approx_distinct(trader_id) AS approx_distinct_traders
  FROM dex_solana.trades
  WHERE block_date >= DATE '{{start_date}}' AND block_date < DATE '{{end_date}}'
  GROUP BY 1, 2
),
ranked AS (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY hour_utc ORDER BY volume_usd DESC) AS rn
  FROM hourly
)
SELECT hour_utc, project, trade_count, volume_usd, approx_distinct_traders
FROM ranked WHERE rn <= 10
ORDER BY 1, volume_usd DESC
