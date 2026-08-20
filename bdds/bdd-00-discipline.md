---
title: bdd-00-discipline
type: bdd
status: active
created: 2026-08-19
updated: 2026-08-19
version: v0.1.0
tags: [bdd, discipline, decisions, gherkin, memory]
paths:
  - "bdds/bdd-*.md"
related:
  - "[[BDD]]"
  - "[[USE-CASES]]"
  - "[[adr-00-adr-doctrine]]"
  - "[[PRD]]"
description: "Discipline and schema for living BDD decision records: Gherkin scenarios with extensive frontmatter, volatile evolution, and persistent memory of architectural and domain behaviors."
applies_when: "Authoring, editing, reading, or validating any BDD decision record in bdds/."
---

# BDD-00 — BDD Decision Records Discipline

BDD decision records under `bdds/` capture **living behavioral and architectural decisions** expressed in executable Gherkin syntax.

Unlike `docs/constitution/BDD.md` (which holds immutable, constitution-grade behavioral laws), records in `bdds/` are **volatile, evolving, and accumulative**.

## 1. Role and Distinction

| Container | Nature | Mutability | Purpose |
|---|---|---|---|
| `docs/constitution/BDD.md` | Constitutional Law | Immutable / Heavy amendment | Foundational behavioral contracts of the product. |
| `bdds/` (`bdd-NN-*.md`) | Decision Memory | Volatile / Living | Technical & architectural behavior decisions, trade-offs, and evolving scenario contracts. |
| `docs/USE-CASES.md` | Use Cases | Living open/close list | Canonical catalogue of user-facing system scenarios (`UC-NN`). |
| `adrs/` (`adr-NN-*.md`) | Governance Rules | Immutable rules (supersession) | Numbered architecture rules and hard invariants. |

## 2. Frontmatter Contract

Every file under `bdds/` declares this structured frontmatter:

- `title`: exact filename slug without `.md` (`bdd-NN-slug`).
- `type`: always `bdd`.
- `status`: `active`, `draft`, `deprecated`, or `merged`.
- `created`: `YYYY-MM-DD`, date of creation.
- `updated`: `YYYY-MM-DD`, date of last modification.
- `version`: harness version matching root `CHANGELOG.md` (`v0.1.0`).
- `tags`: inline list for retrieval (`bdd`, `memory`, domain tags).
- `paths`: list of file globs governed or affected by this decision.
- `related`: list of wikilinks to relevant ADRs, docs, or use cases.
- `description`: 15–45 word declarative summary of the decision.
- `applies_when`: natural language triggers for planning and retrieval.

## 3. Format: Gherkin Scenario

Each record documents the architectural/behavioral decision using Gherkin syntax:

```gherkin
Feature: <Decision summary>

  Scenario: <Behavioral decision contract>
    Given <Context / Precondition / Architectural baseline>
    When <System action / Trigger / Transformation occurs>
    Then <Expected outcome / Invariant / Guaranteed state>
    And <Consequence / Discarded alternative / Secondary guarantee>
```

## 4. Volatility Lifecycle

1. **In-place updates**: As implementations refine, `Given / When / Then` steps may be updated in-place, bumping `updated`.
2. **Mandatory Reading**: Agents working on files matched by `paths` or matching `applies_when` MUST read the relevant `bdds/` before proposing code changes.
3. **Deprecation**: When a behavioral decision is superseded by a newer paradigm or promoted into `docs/constitution/BDD.md`, set `status: deprecated` or `status: merged`.
