# Architecture

```
discover ──▶ licence-check ──▶ register ──▶ (licence-clear only) download
                                                  │  private store
                                                  ▼
                              chronological split (train | holdout)
                                                  │
                                                  ▼
                        past-only feature build ──▶ paper evaluation
```

1. **Discover** — search public catalogues (dataset hubs, research
   archives, exchange public-data portals, on-chain query platforms).
2. **Licence-check** — read the dataset card / terms. Classify as
   permissive, restricted (e.g. personal-research-only, non-commercial),
   paid/gated, or unknown. Only permissive, terms-clear data proceeds.
3. **Register** — append one JSONL record per candidate (schema in
   `schema/registry.schema.json`), including rejected candidates and why.
   The registry itself may contain operator notes, so keep your live
   registry private; publish only the schema.
4. **Download** — licence-clear data goes to a private store outside any
   public repo. Record checksums where the provider supplies them.
5. **Split** — chronological windows: train strictly before holdout.
   Never shuffle time-series rows across the boundary.
6. **Features** — past-only aggregates (see `FEATURE_SPEC.md`); labels
   may look forward, inputs never do.
7. **Evaluate** — paper-only, under criteria frozen before the run.
