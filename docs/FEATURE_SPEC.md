# Feature specification (genericised)

Hourly on-chain aggregates joined to a spot-price snapshot at hour *H*,
using only aggregates with hour < *H* (lag ≥ 1h, no same-hour leakage);
daily account features lagged ≥ 1 day.

- **Activity** — transaction-count z-score (trailing window), success
  rate, approx. active signers z-score, non-vote transactions per block.
- **Fee congestion** — total fees (SOL/hour), average fee (lamports),
  compute units per transaction.
- **DEX flow** — DEX USD-volume z-score, net SOL bought-minus-sold flow,
  distinct traders, aggregator-routed share, per-project concentration.
- **Program mix** — share of the top executing program, instruction
  count/hour z-score, inner-call (CPI) share, call success rate.
- **Account activity (daily)** — approx. distinct active addresses,
  signed/writable counts, gross SOL balance-change volume; forward-fill
  to hourly using only the prior day's value.

Labels are cost-aware: a directional label requires the forward outcome
to beat a round-trip cost + slippage hurdle; otherwise the label is flat.
Forward returns are used only for labelling, never as inputs. On-chain
features are context; keep or cut each slice by holdout ablation.
