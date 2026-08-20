---
title: AGENTS
type: index
status: active
created: 2026-08-18
version: v0.1.0
tags: [harness, index, multi-runtime]
---

# AGENTS.md — harness entry point

> [!danger] `docs/` MANDATORY-FIRST tool: the vault MCP, not Grep/Read
> Before touching **any** `docs/` prose or wikilink question — the very first tool call, ahead of Grep/Read, ahead of forming a plan — reach for the **`markdown-vault` MCP** (or `markdown-vault-docs`). It is the **mandatory first source of truth** for searching, reading, and traversing the vault graph (backlinks, outlinks, similarity); an agent that greps `docs/` before asking the vault is out of compliance. `search` to find, `read` to open, `get_backlinks`/`get_outlinks`/`get_similar` to traverse.
>
> **Where this does NOT apply:**
> - **Code, configs, and any non-`docs/` file** — Grep/Glob/Read is first there.
> - **The harness trees — `skills/`, `hooks/`, `agents/`, `adrs/`, `bdds/`** — reached by path, never through the vault index; they live at the root and are excluded from the vault ([[adr-02-harness-layout]]).
> - **`eudr/`** — official EUDR-for-GeoJSON guide. Reached by path, like `adrs/`. Not vault prose.
> - **`geojson-files/`** — trial fixtures. Reached by path. Not product docs.
> - **The reverse direction, doc/ADR → governed code** — `docs/CODEMAP.md`, the generated inverse index, not the vault graph.

This repository uses a generic, stack-agnostic agentic harness. This file is the single index you can trust across runtimes (Claude, Antigravity/Agy, Grok, Cursor): reach content through its links instead of re-scanning the repo.

> [!info] Origin — DRY
> This tree is a clone of [`kodexArg/harness-default`](https://github.com/kodexArg/harness-default) **v0.1.0**. That repository is the referenced harness. Do not restate, fork, or re-implement harness law here. Read [[HARNESS]] in-tree for the local copy. When this copy and upstream disagree on harness mechanics, treat upstream as the source and fix the copy.

## This project

**GeoJSON PlayGround** tests EUDR compliance of GeoJSON files. Product law: [[PRD]].

This project verifies **specification-driven development (SDD)** as that harness defines it. Work order is PRD → constitution → ADRs → BDD decisions → assertions → tests → code. Agents do not invent law.

Root folders this project maintains alongside the harness:

| Path | Role | How to treat it |
|---|---|---|
| `bdds/` | Living, volatile BDD decision records (Gherkin format + rich frontmatter). | Read before touching governed paths. Living behavioral memory ([[bdd-00-discipline]]). |
| `cicd/` | Complete CI/CD definitions, pipeline manifests, workflows, and test runners. | SSOT for CI/CD infrastructure and deployment rules. |
| `eudr/` | Official EUDR-for-GeoJSON directives. Permanent and fundamental. | Read before any GeoJSON or EUDR work. Changes are constitution-grade. |
| `geojson-files/` | Free layout for trial `.geojson` / `.json`. | Fixtures. Do not review them as static product files. |

This file and [[PRD]] stay **stack-agnostic**. The harness can govern Flet, Astro 7, Svelte, React, Angular 22, or any later stack. Do not write a framework into either document.

> [!warning] The ABC — verify before adding ANYTHING
> 1. **Does it follow [[PRD]]?** (`docs/constitution/PRD.md`)
> 2. **Does it comply with the ADRs?** (`adrs/`)
> 3. **Does it honor active BDD decisions?** (`bdds/`)
> 4. **Does it modify [[API]]?** (`docs/API.md`)
> 5. **Does it honor `eudr/`?** — required when the work touches GeoJSON or EUDR.
>
> This is the ABC of every request, no matter how small. To make it possible, **[[PRD]] and [[API]] MUST be held in memory at all times**: the main session preloads both at session start, and a dispatched subagent reads both as its first act; either way they are re-read whenever they change. For GeoJSON work, hold `eudr/` and `bdds/` the same way.

## Authority & Architecture Hierarchy

Authority flows strictly top-down ([[adr-01-constitution]]):
1. `[[PRD]]` (`docs/constitution/PRD.md`): Ultimate objective and scope.
2. `docs/constitution/`: Governance and operational contracts (including `BDD.md`).
3. `adrs/`: Architecture Decision Records stating numbered rules and triggers ([[adr-00-adr-doctrine]]).
4. `bdds/`: Living, volatile BDD decision records in Gherkin syntax ([[bdd-00-discipline]]).
5. `eudr/`: Official EUDR-for-GeoJSON guide. Binding when the work is GeoJSON or EUDR.
6. `docs/`: Living documentation, APIs, and glossaries.
7. `code`: Implementation.

Where layers disagree, the higher layer wins. When code and an ADR disagree, the ADR is right and the code is the defect. Subagents never invent project law.

## The Development Loop

1. **Issue first:** Every non-trivial change enters via an issue.
2. **Isolated Worktree:** Changes develop on a separate branch/worktree (`kwf/<issue>-<slice>`), never directly on main.
3. **Proving Tests first (TDD):** For assertion-driven features and bug fixes, write failing tests before code ([[TDD]]).
4. **Guardian Dispatch Safety Net:** Run `python3 hooks/khook-guardian-dispatch --bundle` before closing a batch. Paste payload into owed guardians (`kbot-prd`, `kbot-adr`) in parallel on cheap tier.
5. **PR to Main:** Merge strictly via a verified Pull Request.

## Multi-Runtime Directory Layout

The repository maintains **one real copy** of every harness artifact at the root. Runtime-specific folders link to these root SSOTs:

- `adrs/` — Architecture Decision Records (canonical rules & triggers)
  - `.claude/rules -> ../adrs`
- `bdds/` — Living BDD decision records in Gherkin syntax ([[bdd-00-discipline]])
- `cicd/` — Complete CI/CD definitions, pipeline specs, and automation scripts
- `agents/` — Autonomous agent role definitions & souls (`agents/souls/`)
  - `.claude/agents -> ../agents`
  - `.agents/agents -> ../agents` (Cursor / Grok task discoverability)
- `hooks/` — Automation hooks attached to agent lifecycle events
  - `.claude/hooks -> ../hooks`
- `skills/` — Self-contained instruction packages
  - `.claude/skills -> ../skills`
  - `.grok/skills -> ../skills` (Grok skill discovery)
- `eudr/` — Official EUDR-for-GeoJSON directives (this project)
- `geojson-files/` — Trial GeoJSON / JSON fixtures (this project; free layout)

## Harness tools (available)

Inventory and grouping live in [[HARNESS]]. This list is the short index so the tools stay in reach:

- **Law:** `k-assertion-review` (laws → tests → code via [[TDD]]), `k-triage-and-fix` (issue → PR party).
- **Docs:** `k-live-doc`, `k-markdown-vault`, `k-obsidian-markdown`, `k-report` / `k-reporte`.
- **Orchestration:** `k-orchestrator`, `k-triage`, `k-wf-triage-and-fix`.
- **Hooks:** `khook-repo-health.py`, `khook-load-ssot.py` (preloads [[PRD]] + [[API]]), `khook-load-adr-index.py`, `khook-require-pr-flow.py`, `khook-check-adr.py`, `khook-guardian-dispatch` / `khook-dispatch-guardians.py`, `khook-pre-commit`.
- **Guardians:** `kbot-prd` (objective), `kbot-adr` (rules), `kbot-bdd` (behavior), `kbot-api` (interfaces). They report. They do not dispatch.
- **Delivery cast (`kwf-*`):** forest → tavern → camp → stalking → plaza → post-bard.
- **Workers (`kbot-*`):** planner, builder, auditor, critic, janitor, changelog, document-this, evaluate, low / medium / high.

Do not copy these playbooks into new files. Load the skill or agent by path.

## Agent Roster

- **Guardians:**
  - `kbot-prd`: Gates product scope and constitution (`docs/constitution/PRD.md`, `docs/constitution/*.md`).
  - `kbot-adr`: Gates architectural rules and decisions (`adrs/adr-*.md`, `agents/*.md`).
  - `kbot-bdd`: Gates living behavioral memory and scenario contracts (`bdds/*.md`, `docs/constitution/BDD.md`).
  - `kbot-api`: Gates API route surface and contracts (`docs/API.md`, `docs/INTERFACES.md`).
- **Delivery Cast (`kwf-*`):**
  - `kwf-hunter`, `kwf-falcon`, `kwf-hound`: Forest phase — issue triage, duplicate checking, codebase recon.
  - `kwf-mage`, `kwf-sorcerer`, `kwf-mouse`: Tavern phase — task planning & ADR lookup.
  - `kwf-warrior`, `kwf-archer`, `kwf-dwarf`, `kwf-thief`, `kwf-elf-mage`, `kwf-paladin`: Camp phase — slice implementation.
  - `kwf-priest`, `kwf-shadow`: Stalking phase — secrets review & blind code review.
  - `kwf-bard`: Plaza phase — PR generation and issue reporting.
- **Orchestration Workers (`kbot-*`):**
  - `kbot-planner`, `kbot-builder`, `kbot-auditor`, `kbot-critic`, `kbot-janitor`, `kbot-changelog`, `kbot-document-this`, `kbot-evaluate`.

## Verification Gates

| Gate | Runner | Trigger | Blocks Merge? |
|---|---|---|---|
| Harness Suite (`python3 tests/harness/run_all.py`) | CI / Local | Every PR / commit touching harness | **Yes** |
| ADR Schema & Doctrine (`khook-check-adr.py`) | Hook / CI | Changes to `adrs/*.md` | **Yes** |
| API Conformance (`khook-check-api.py`) | Hook / CI | Changes declaring routes | **Yes** |
| Guardian Safety Net (`khook-guardian-dispatch`) | Hook / Operator | Pre-commit (warns), PR close | **Yes** (at PR close) |
| Live-Doc Sync (`python3 skills/k-live-doc/link.py --check`) | CI / Local | Changes to code / docs | **Yes** |
