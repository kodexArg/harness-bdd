---
title: adr-05-cicd-orchestration
type: adr
status: active
created: 2026-08-19
version: v0.1.0
tags: [adr, cicd, pipeline, automation, tests, workflows]
paths:
  - "cicd/*"
  - "cicd/**/*"
  - ".github/workflows/*"
related_adrs:
  - "adr-00-adr-doctrine"
  - "adr-01-constitution"
  - "adr-02-harness-layout"
  - "adr-04-guardians-and-delivery"
related_agents: []
description: "Establishes cicd/ as the dedicated orchestration layer for pipelines, automated verification gates, and deployment workflows. Forbids housing domain test suites in cicd/ and requires pipelines to invoke tests in their canonical domain roots."
applies_when: "Configuring CI/CD pipelines, workflows, build scripts, verification gates, or automated deployment runners."
---

# ADR-05 — CI/CD orchestration layer

Rules only; workflow specs and pipeline manifests live in `cicd/` and [[HARNESS]].

1. **Orchestration only, never domain test storage.** `cicd/` owns pipeline definitions, runner scripts, workflow triggers, and deployment manifests. Domain test suites (unit, integration, e2e, proving tests, harness suite) live strictly in their canonical domain roots (`tests/` or alongside code) and MUST NOT be housed within `cicd/`.

2. **Standard internal layout.** Artifacts under `cicd/` organize into:
   - `cicd/workflows/`: Pipeline manifests and workflow definitions (e.g. GitHub Actions, GitLab CI).
   - `cicd/scripts/`: Runner scripts, environment bootstrapping, and test invocation wrappers.
   - `cicd/smoke/`: Pipeline-specific post-deploy healthchecks and smoke tests.

3. **Canonical invocation.** CI workflows and pipeline scripts MUST invoke test runners and verification scripts via explicit commands targeting their canonical paths (`tests/harness/run_all.py`, `hooks/khook-*.py`, `tests/`) rather than embedding inline domain test logic in pipeline manifests.

4. **Automated gate enforcement.** Every CI pipeline gate matching a merge target MUST enforce harness suite integrity, ADR schema compliance, and API conformance before permitting deployment.
