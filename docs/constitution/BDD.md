---
title: BDD
description: Behavior law at constitution level — the binding behaviors of the product, each enforced by executable Gherkin scenarios in USE-CASES
version: v0.1.0
updated: 2026-08-20
---

This file is **constitution-grade behavior law**. [[PRD]] links here and
makes it binding: a behavior written in this file is not optional, and code
that violates it is the defect ([[adr-01-constitution]]).

The discipline: each behavior below is stated as outcome law and enforced
by executable Gherkin scenarios in [[USE-CASES]], proven by tests through
[[TDD]]. A behavior the project promises to keep forever collapses into an
assertion under `docs/assertions/` and links back to its scenario. Law
lives here; scenarios live in [[USE-CASES]]; proofs live in tests. None of
the three replaces the others.

Living, volatile behavioral decisions live in `bdds/` ([[bdd-00-discipline]]). Unlike the constitutional and immutable laws defined in this document, `bdds/` holds the evolving memory of architectural and system behavior decisions expressed in Gherkin scenarios with rich frontmatter.

## Exclusion zones (holes)

EUDR does not allow interior rings (holes / null zones) in plot geometry.
Enforced by UC-02 through UC-11 in [[USE-CASES]]. Official basis:
[[eudr-02-geojson-submission]] §3 (interior rings forbidden — EC GeoJson
File Description v1.2) and [[eudr-01-regulation-core]] (the geolocation
duty, Art. 9; the 4 ha / 6-decimal rule, Art. 2(28)).

- **Judgment before repair.** A holed plot is first reported non-compliant,
  with interior rings named as the reason (UC-02). A clean, valid plot
  passes untouched (UC-03).
- **Repair outcome is law, algorithm is not.** The default conversion must
  return geometry with zero interior rings whose area equals the exterior
  minus the exclusion zone (UC-04). Plain geometric difference is
  documented as insufficient for a strictly interior hole — the void
  reappears as an interior ring — so the implementation must split the
  ring into pieces or cut a slit. Any algorithm that meets the outcome is
  acceptable; any that does not is a defect.
- **Fallbacks declare their cost.** The exterior-only fallback erases the
  exclusion zone; it is allowed only with the area loss reported (UC-05).
- **Structure is preserved.** Multi-part geometry is repaired per part
  (UC-06); invalid topology is repaired before conversion and the repair
  reported (UC-07); a feature keeps its properties and id, and a
  collection its feature count, through conversion (UC-08, UC-09).
- **Rejection is explicit.** Empty or null geometry is invalid and never
  converted (UC-10); documents that are neither Feature nor
  FeatureCollection are rejected with an unsupported-type error (UC-11).

## Plot size decides geometry shape

Official basis: [[eudr-01-regulation-core]] and
[[eudr-02-geojson-submission]] §2 (Art. 2(28) — the 4-hectare rule).
Enforced by UC-12 and UC-13 in [[USE-CASES]].

- **Shape follows size.** A non-cattle plot larger than 4 hectares MUST be
  a polygon tracing its perimeter; submitted as a point it is
  non-compliant (UC-12). A plot of 4 hectares or less MAY be a point
  (UC-13). Cattle establishments may always be points.
- **The Area property is emitted, never assumed.** The Information System
  defaults a missing `Area` on point features to 4 hectares; the product
  emits it explicitly.

## Coordinates: one system, one order, six decimals

Official basis: [[eudr-02-geojson-submission]] §4 (EPSG:4326, `[lon, lat]`)
and Art. 2(28) (precision). Enforced by UC-14 and UC-15 in [[USE-CASES]].

- **One CRS.** Coordinates are WGS 84 / EPSG:4326 decimal degrees, ordered
  `[longitude, latitude]`; anything else is reprojected or rejected, and
  the correction is reported (UC-14).
- **Six decimals.** Coordinates carry at least six decimal digits; a
  shortfall is flagged against Art. 2(28) (UC-15).

## Rings closed, geometry sound

Official basis: [[eudr-02-geojson-submission]] §3 and §6 (EC GeoJson File
Description v1.2). Enforced by UC-16 in [[USE-CASES]].

- **A broken ring is non-compliant** — unclosed, fewer than four coordinate
  pairs, or self-intersecting; the defect is named (UC-16). Repair follows
  UC-07: fixed first, judged on the repaired geometry, repair reported.

## The submission envelope

Official basis: [[eudr-02-geojson-submission]] §5. Enforced by UC-17 and
UC-18 in [[USE-CASES]].

- **The envelope has rules too.** A submission is a FeatureCollection, per
  commodity, within 25 MB; anything else is rejected with the failed rule
  named (UC-17). In commodity-level (Type II) files every feature carries
  `ProducerCountry` (UC-18).

## The geometry vocabulary is closed

Official basis: [[eudr-02-geojson-submission]] §1. Enforced by UC-19 in
[[USE-CASES]].

- **Four shapes only.** Point, MultiPoint, Polygon, MultiPolygon are the
  entire vocabulary; LineString and MultiLineString are rejected as
  production places (UC-19).
