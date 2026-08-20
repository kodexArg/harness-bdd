---
title: Product Requirements Document
description: GeoJSON PlayGround — EUDR-compliance playground for GeoJSON; SDD via kodexArg/harness-default; stack-agnostic
version: v0.1.0
updated: 2026-08-20
---

**GeoJSON PlayGround** is a playground to test **EUDR compliance** of GeoJSON files. The product exists so EUDR stays in firm context on every trial, review, and repair of a GeoJSON document.

EUDR for this project lives in `eudr/` (index: `eudr/README.md`; verified law: [[eudr-01-regulation-core]] and [[eudr-02-geojson-submission]]). That tree is the official, permanent, and fundamental guide. Agents and people read it before they touch GeoJSON. It is not optional colour.

This project also **verifies specification-driven development (SDD)** as defined by [`kodexArg/harness-default`](https://github.com/kodexArg/harness-default). That repository is the referenced harness. This repo does not repeat harness law (DRY). The in-tree constitution, ADRs, agents, hooks, and skills are the local copy of that standard.

The work to do is **review and repair GeoJSON**. This document does not pick a language, UI kit, or host. The same harness — and this PRD — can govern a project built in Flet, Astro 7, Svelte, React, Angular 22, or any later stack.

## Who it serves

- **Compliance operator** — drops a `.geojson` or `.json` file, checks it against EUDR, and repairs what fails.
- **Author / agent** — works under SDD: this [[PRD]] → constitution → ADRs → assertions → tests → code. They do not invent product law.

The narratives behind them live in [[USER-STORIES]].

## The horizon

A playground where a GeoJSON file can be tried, judged, and repaired against the EUDR guide in `eudr/`. Trial files sit in `geojson-files/` under a free layout.

This document stays stack-agnostic. Stack choice is not a PRD fact.

Direction beyond: keep EUDR context firm as files and rules grow. Keep SDD honest by referencing `kodexArg/harness-default` instead of forking harness law.

## Project trees (boundaries)

| Path | Role | Bound |
|---|---|---|
| `eudr/` | Official EUDR-for-GeoJSON directives. Permanent harness addition. | Binding guide. Not application code. |
| `geojson-files/` | Free drop zone for trial `.geojson` and `.json`. Any inner layout. | Fixtures. Not static product assets. They do not pass product review. |

## Behavior in scope

The behavior of this product is law at constitution level: it lives in
[[BDD]], and this document binds it. The first behavior owned is the EUDR
prohibition of interior rings (exclusion zones) in plot geometry, enforced
by UC-02 through UC-11 in [[USE-CASES]].

## What it must do

Watch the assertions first. A conventional PRD inlines its use cases and
user stories here; this harness keeps behavior with its owners:

- **`docs/assertions/`** — the laws. Owner-reserved, kept few; every
  assertion that exists is binding and proven by linked tests through
  [[TDD]] and `k-assertion-review`. None existing is healthy
  ([[assertion-00-discipline]]).
- **[[USE-CASES]]** — the behavior, in Gherkin, an open/close list.
- **[[USER-STORIES]]** — who wants what and why, accepted through their
  cases.
- **[[REQUIREMENTS]]** — the functional and non-functional ground the
  implementation must satisfy.

This section is agnostic to any product: it ships final and stays as
written.
