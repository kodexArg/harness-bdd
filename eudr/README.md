---
title: EUDR — official context for GeoJSON PlayGround
description: Index of the verified EUDR directives that bind all GeoJSON work in this repository
version: v0.1.0
updated: 2026-08-20
---

# EUDR — official context

This tree holds the **verified EUDR context** of the project and nothing
else: markdowns with clear instructions and their sources. It is a
permanent harness addition ([[PRD]], [[adr-01-constitution]], AGENTS.md): read it before any GeoJSON
or EUDR work. Changes here are constitution-grade.

Rules of the tree:

- **Instructions, not essays.** Each file states rules imperatively; every
  rule cites its source and verification date.
- **`UNVERIFIED:` is not law.** A rule without a confirmed official source
  stays marked until verified; never implement against it.
- **Official beats secondary.** Where a third-party validator contradicts
  the Commission text, the Commission text wins and the conflict is noted.

## Files

| File | Covers |
|---|---|
| [[eudr-01-regulation-core]] | Regulation (EU) 2023/1115 core: scope (Annex I), geolocation duty (Art. 9), the 4 ha polygon rule and 6-decimal precision (Art. 2(28)), definitions, application dates after the 2024/3234 and 2025/2650 postponements. |
| [[eudr-02-geojson-submission]] | EUDR Information System (TRACES NT) GeoJSON rules: accepted geometry types, **interior rings forbidden**, EPSG:4326 `[lon, lat]`, ring closure and validity, Feature/FeatureCollection format, 25 MB cap, submission API. |

## Binding consequences for this product

- Any GeoJSON the product emits MUST satisfy `eudr-02` — this is the law
  that [[BDD]] *Exclusion zones* enforces through UC-02…UC-11 in
  [[USE-CASES]].
- Any GeoJSON the product accepts SHOULD be judged against both files:
  `eudr-01` for the legal duty, `eudr-02` for the format.
