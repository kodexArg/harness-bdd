---
title: Use Cases
description: The system's behavior as Gherkin scenarios — an open/close list, one case per chapter
version: v0.1.0
updated: 2026-08-20
---

A use case is one behavior of the system, and Gherkin is its required
language: every case is a `Given / When / Then` scenario, concrete enough to
walk through. Prose around a scenario may set context; the scenario is the
case.

This is an open/close file, not a folder: cases live as `##` chapters that
open and close as the product evolves, and the file churns for the life of
the project. A case is cited from anywhere as `UC-NN`; numbers are appended,
never reused, so a citation stays true even after its case closes. A case
the project promises to keep forever collapses into an assertion — the
scenario made one paragraph that must always hold
([[assertion-00-discipline]]) — and the assertion links back here from its
`RELATED`.

Stories in [[USER-STORIES]] reach their acceptance through this file: a
story names its cases in its `Realized by` line, and the story is accepted
when those cases pass.

The first case ships filled: the harness's canonical example, the same
scenario the README and the assertion discipline collapse into an assertion.
A cloned project opens its own behavior at `UC-02`, and closes `UC-01` the
day it stops being true of the product.

## UC-01 — Stored value displayed intact

```gherkin
Given a value X stored in the database
When the frontend displays X
Then the value shown equals the value stored
```

## UC-02 — Exclusion zone reported as non-compliant

EUDR does not allow interior rings (holes / null zones) in plot geometry.
Detection comes before any repair: the operator must see the plot judged,
not silently fixed.

```gherkin
Given a GeoJSON plot whose polygon has one interior ring
When the plot is validated for EUDR compliance
Then the report flags the geometry as non-compliant
And the report names interior rings as the reason
```

## UC-03 — Clean plot passes unchanged

```gherkin
Given a GeoJSON plot whose polygon has no interior rings
And the polygon is topologically valid
When the plot is validated for EUDR compliance
Then the report marks the geometry as compliant
And the geometry is returned unmodified
```

## UC-04 — Holed plot converted to hole-free geometry, area preserved

The core repair case. The outcome — not the algorithm — is the law: zero
interior rings, and the kept area equals the exterior minus the exclusion
zone. Note: plain geometric difference cannot satisfy this for a strictly
interior hole (the void reappears as an interior ring); the implementation
must split the ring into pieces or cut a slit from exterior to hole.

```gherkin
Given a GeoJSON plot whose polygon has one interior ring strictly inside the exterior
When the plot is converted to an EUDR-compatible geometry
Then the result has no interior rings
And the area of the result equals the exterior area minus the exclusion area
And the result validates as EUDR-compliant
```

## UC-05 — Exterior-only conversion declared as area-losing

Keeping only the outer ring is a legitimate fallback, but it erases the
exclusion zone. The operator must be told the area grew.

```gherkin
Given a GeoJSON plot whose polygon has one interior ring
When the plot is converted with the exterior-only strategy
Then the result has no interior rings
And the result covers the exclusion zone
And the report states that the exclusion area was lost
```

## UC-06 — Multi-plot geometry repaired per part

```gherkin
Given a GeoJSON MultiPolygon where some parts have interior rings and others do not
When the geometry is converted to an EUDR-compatible geometry
Then every part of the result has no interior rings
And the parts without holes are preserved unmodified
```

## UC-07 — Invalid topology repaired before conversion

Self-intersecting or otherwise invalid input is repaired first; the
compliance judgment applies to the repaired geometry.

```gherkin
Given a GeoJSON plot whose polygon is topologically invalid
When the plot is processed for EUDR compliance
Then the geometry is repaired before any hole conversion
And the final result is topologically valid
And the repair is reported
```

## UC-08 — Feature identity survives conversion

```gherkin
Given a GeoJSON Feature with properties and an id
When the feature's geometry is converted to an EUDR-compatible geometry
Then the output feature keeps the same properties
And the output feature keeps the same id
```

## UC-09 — FeatureCollection converted feature by feature

```gherkin
Given a GeoJSON FeatureCollection containing features with and without holes
When the collection is converted to EUDR-compatible geometries
Then every feature in the output collection has no interior rings
And the output collection has the same number of features as the input
```

## UC-10 — Empty or null geometry rejected

```gherkin
Given a GeoJSON feature with an empty or null geometry
When the feature is validated for EUDR compliance
Then the report marks the geometry as invalid
And no conversion is attempted
```

## UC-11 — Unsupported GeoJSON type rejected

```gherkin
Given a GeoJSON document that is neither a Feature nor a FeatureCollection
When the document is submitted for conversion
Then the document is rejected with an explicit unsupported-type error
```

## UC-12 — Large plot submitted as a point is non-compliant

The 4-hectare rule ([[eudr-01-regulation-core]] Art. 2(28)): shape follows
size.

```gherkin
Given a non-cattle plot larger than 4 hectares
When the plot is submitted as a Point geometry
Then the report marks the plot as non-compliant
And the report names the polygon requirement as the reason
```

## UC-13 — Small plot submitted as a point passes

```gherkin
Given a plot of 4 hectares or less
When the plot is submitted as a Point with WGS 84 coordinates of at least six decimal digits
Then the report marks the plot as compliant
```

## UC-14 — Wrong coordinate system or order is corrected or rejected

```gherkin
Given a plot whose coordinates are not WGS 84 (EPSG:4326) or not ordered [longitude, latitude]
When the plot is validated for EUDR compliance
Then the coordinates are reprojected or the plot is rejected
And the correction or rejection is reported
```

## UC-15 — Insufficient coordinate precision flagged

```gherkin
Given a plot whose coordinates carry fewer than six decimal digits
When the plot is validated for EUDR compliance
Then the report flags the precision shortfall against Article 2(28)
```

## UC-16 — Broken ring is non-compliant

```gherkin
Given a polygon with an unclosed ring, fewer than four coordinate pairs, or a self-intersection
When the polygon is validated for EUDR compliance
Then the report marks the geometry as non-compliant
And the report names the ring defect as the reason
```

## UC-17 — Malformed submission envelope rejected

```gherkin
Given a geolocation file that is not a FeatureCollection, exceeds 25 MB, or mixes commodities
When the file is submitted for validation
Then the file is rejected
And the report names the envelope rule that failed
```

## UC-18 — Commodity-level feature without producer country rejected

```gherkin
Given a Type II (commodity-level) file
When a feature lacks the ProducerCountry property
Then the feature is rejected
And the report names the missing property
```

## UC-19 — Line geometry rejected as production place

```gherkin
Given a feature whose geometry is a LineString or MultiLineString
When the feature is validated for EUDR compliance
Then the feature is rejected as an invalid production-place shape
```
