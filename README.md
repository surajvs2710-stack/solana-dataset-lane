# Solana Dataset Lane — design, registry schema & query templates

By **Suraj Singh** ([@surajvs2710-stack](https://github.com/surajvs2710-stack)).

The *design* of a dataset-discovery lane for Solana trading research:
how candidate datasets are found, licence-checked, registered, and turned
into leakage-safe features — plus the registry schema and DuneSQL query
templates used to build hourly on-chain aggregates.

**No datasets are included or redistributed here.** Market/on-chain data
from exchanges and data providers (e.g. Binance, Kraken, OKX, Dune) is
subject to those providers' licences and terms; this repository contains
only original tooling design, schemas, documentation, and query templates.
You must obtain data yourself, under your own account and licence, and
check each source's terms before any use — especially commercial use or
redistribution.

## What's inside

| Path | Contents |
|---|---|
| `docs/LANE.md` | Lane mission and operating rules |
| `docs/ARCHITECTURE.md` | Flow: discover → licence-check → register → split → features |
| `docs/FEATURE_SPEC.md` | Genericised past-only feature specification |
| `schema/registry.schema.json` | JSON Schema for one registry record (JSONL, one per dataset) |
| `schema/registry.example.jsonl` | Synthetic example records (fictional) |
| `queries/` | DuneSQL templates for hourly/daily Solana aggregates |

## Core rules

1. **Licence first.** Record the licence before downloading or training on
   anything. Unknown licence = registered, not downloaded, not used.
2. **No paid/gated data** without an explicit decision by the operator.
3. **Chronological splits only** — train window strictly before holdout;
   holdout is scoring-only, never trained on.
4. **Past-only features** — aggregates for hour *H* may only use data from
   before *H* (daily features lagged at least one day).
5. **No credentials in files** — API keys live in a secret store / env,
   never in the registry, queries, or docs.
6. **Paper-only evaluation** under frozen criteria before any live use.

## Using the queries

Templates in `queries/` target Dune's Solana tables
(`solana.transactions`, `solana.blocks`, `solana.instruction_calls`,
`solana.account_activity`, `dex_solana.trades`). Replace
`{{start_date}}` / `{{end_date}}` with your window (UTC, end exclusive)
or bind them as Dune query parameters. They return bounded aggregates
only — no raw transaction dumps. Dune access, credits, and export rights
depend on your Dune plan; check Dune's current terms.

## Licence

MIT — see `LICENSE`. The MIT licence covers only the original material in
this repository, not any third-party data you fetch with it.
