# Dataset Searching Lane

Mission: continuously search for Solana trading-relevant datasets, verify
licence / size / downloadability, download only licence-clear ones (into a
private data store, never into this repo), and register everything —
including the ones rejected, with the reason.

Rules:

- Licence check before any training use; unknown licence means no use.
- No paid or gated data without an explicit operator decision.
- Chronological train/holdout splits; holdout untouched by training.
- Paper-only evaluation under frozen gates.
- No credentials in files; keys come from a secret store at runtime.
- Registry: one JSON object per dataset (see `schema/`), recording name,
  URL, source, licence, size, relevance, and status.
