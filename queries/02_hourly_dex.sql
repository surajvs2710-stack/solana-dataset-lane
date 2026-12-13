-- DuneSQL: hourly Solana DEX aggregates, window [{{start_date}}, {{end_date}}) UTC, exclusive end
-- Table: dex_solana.trades (partition: block_month, block_date)
SELECT date_trunc('hour', block_time) AS hour_utc,
       COUNT(*) AS dex_trade_count,
       SUM(amount_usd) AS dex_volume_usd,
       SUM(fee_usd) AS dex_fees_usd,
       approx_distinct(trader_id) AS approx_distinct_traders,
       SUM(CASE WHEN token_bought_symbol = 'SOL' THEN token_bought_amount ELSE 0 END) AS sol_bought,
       SUM(CASE WHEN token_sold_symbol = 'SOL' THEN token_sold_amount ELSE 0 END) AS sol_sold,
       SUM(CASE WHEN token_bought_symbol = 'SOL' THEN token_bought_amount ELSE 0 END)
         - SUM(CASE WHEN token_sold_symbol = 'SOL' THEN token_sold_amount ELSE 0 END) AS net_sol_flow,
       AVG(CASE WHEN lower(trade_source) LIKE '%jupiter%' THEN 1.0 ELSE 0.0 END) AS jupiter_routed_share
FROM dex_solana.trades
WHERE block_date >= DATE '{{start_date}}' AND block_date < DATE '{{end_date}}'
GROUP BY 1
ORDER BY 1
