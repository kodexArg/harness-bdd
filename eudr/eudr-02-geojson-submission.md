---
title: EUDR GeoJSON submission rules
description: Verified geolocation and GeoJSON file rules of the EUDR Information System (TRACES NT due-diligence-statement API)
version: v0.1.0
updated: 2026-08-20
---

# EUDR GeoJSON submission rules

**How to use this file:** these are the binding rules for any GeoJSON this product accepts or emits. Each rule cites its source and the verification date. Rules marked `UNVERIFIED:` have no confirmed official source and MUST NOT be treated as EUDR law until verified.

Companion: [[eudr-01-regulation-core]] (the regulation's legal core). Index: `eudr/README.md`. Enforced as behavior law by [[BDD]].

## 1. Geometry types

- Accepted geometry types: **Point, MultiPoint, Polygon, MultiPolygon**.
- **LineString and MultiLineString MUST NOT be used** — the EUDR Information System explicitly declares them invalid shapes for production places and does not process them.
- GeometryCollections are part of RFC 7946 but the EC specification does not list them as accepted production-place shapes; avoid them. `UNVERIFIED:` whether the system actively rejects GeometryCollection or silently ignores it.

*Source: EC "EUDR GeoJson File Description" v1.2 (2024-07-04), §3 Definitions. Verified 2026-08-20. Note: a later version (v1.5, reportedly May 2025) is referenced by secondary sources but was not retrieved; rules below may have drifted there.*

## 2. The 4-hectare rule (Point vs Polygon)

- A plot of land **of more than 4 hectares** (for commodities other than cattle) **MUST be provided as a Polygon** with sufficient latitude/longitude points to describe the perimeter of the plot.
- A plot of 4 ha or less **MAY be provided as a single Point** (one latitude/longitude pair). Polygons remain valid for small plots.
- Cattle establishments are exempt from the polygon requirement; a point is always acceptable for cattle.
- The `Area` property (hectares) on Point features is optional in the Information System; if omitted, **the system defaults it to 4** — emit it explicitly rather than relying on the default.

*Sources: Regulation (EU) 2023/1115, Article 2(28) (definition of "geolocation"); EC "EUDR GeoJson File Description" v1.2, §4 ("Area … if it is not provided, then it will be set by default to '4'"). Verified 2026-08-20.*

## 3. Interior rings (holes) — FORBIDDEN

- **Polygons MUST NOT contain interior rings (holes, "doughnut" shapes).** The EC specification states plainly: *"Polygons with holes (i.e., doughnut shapes) and shapes with crossing lines (like a figure eight for example) are not supported and will not be processed."*
- To represent an excluded area, split the shape — the EC document suggests combining two half-doughnut polygons, or emitting the excluded area as separate polygons.
- **Self-intersecting polygons MUST NOT be used** — same citation as above ("shapes with crossing lines … are not supported and will not be processed").
- Caveat: one secondary source (EUDR Geolocation Toolkit) claims holes are "ignored" (only the outer boundary read). That contradicts the official v1.2 text ("not supported and will not be processed"). The official text wins: treat holes as rejected.

*Source: EC "EUDR GeoJson File Description" v1.2, §3 Definitions ("Important note"). Verified 2026-08-20.*

## 4. Coordinate reference system, order, precision

- Coordinates MUST be **WGS 84, EPSG:4326**, longitude and latitude in **decimal degrees**. This is the only CRS supported by the EUDR Information System; data in other systems MUST be reprojected before submission. Do not add a custom `crs` member (RFC 7946 default).
- Coordinate order MUST be **[longitude, latitude]** — longitude first, per RFC 7946 as adopted by the EC specification.
- Precision: latitude and longitude coordinates MUST use **at least six decimal digits** (from the Regulation's definition of geolocation, Article 2(28)). `UNVERIFIED:` whether the Information System actively rejects coordinates with fewer than 6 decimals, or whether this is only a legal-precision requirement — no official document retrieved states enforcement behaviour.

*Sources: Regulation (EU) 2023/1115, Article 2(28); EC "EUDR GeoJson File Description" v1.2, §2–3; EC Expert Group presentation "Information System Progress" (2024-04-24): "Coordinates must be provided in conformance to the WGS84 standard with EPSG:4326 projection system regardless of the input method (UI or API)". Verified 2026-08-20.*

## 5. File format, properties, limits

- The file MUST be a **GeoJSON FeatureCollection** of Features, one Feature per plot/point. GeoJSON per RFC 7946.
- Two official file variants exist:
  - **Type I** — for the web service (API) and the UI import at producer level: features with geometry plus optional properties.
  - **Type II** — for the UI import at commodity level (multiple producers): every Feature MUST carry the `ProducerCountry` property (ISO 3166-1 alpha-2 code); features are grouped by `ProducerName` + `ProducerCountry`.
- Recognised properties (case-sensitive): `ProducerName` (optional), `ProducerCountry` (country of production, ISO2), `ProductionPlace` (optional name — the EC recommends providing it), `Area` (hectares, for Point features). Unknown syntactically valid properties are ignored.
- Geolocation files are provided **per commodity** of the DDS.
- Maximum file size: **25 MB per DDS**; the EC notes a limit on coordinate pairs per DDS underlies this. `UNVERIFIED:` exact maximum number of coordinate pairs / plots / vertices — the 25 MB figure is official, any numeric vertex or plot cap found elsewhere is secondary only.

*Sources: EC "EUDR GeoJson File Description" v1.2, §3–4; EC Expert Group presentation "Information System Progress" (2024-04-24), slides "EUDR system – Geolocation data". Verified 2026-08-20.*

## 6. Ring closure and polygon validity

- A polygon ring MUST be **closed**: the first and last positions MUST coincide geographically (same coordinates).
- A polygon MUST consist of **at least four coordinate pairs** (three distinct vertices plus the closing repeat).
- Polygons MUST NOT self-intersect (see §3).

*Source: EC "EUDR GeoJson File Description" v1.2, §3 Definitions. Verified 2026-08-20. (These match RFC 7946 §3.1.6.)*

## 7. API / submission endpoints

- The DDS API is a **SOAP web service** (WSDL-described), authenticated with an EC-granted "web service user" tied to EU Login credentials.
- Supported operations: **Submit a new DDS** (returns a UUID), **Retrieve DDS information** (reference number & status), **Amend an existing DDS**, **Retract an existing DDS** (cancel/withdraw). Geolocation data is submitted as a GeoJSON file parameter of the Submit DDS call.
- Acceptance (sandbox) environment WSDL, confirmed live: `https://webgate.acceptance.ec.europa.eu/tracesnt-alpha/ws/EUDRSubmissionServiceV1?wsdl`. Sibling services on the same host: `EUDRRetrievalServiceV1`, `EudrEchoService`.
- Access requires an EU Login + web-service user created in the EUDR Acceptance environment, granted via SANTE/TRACES support; operators must pass EC conformance tests before production clearance.
- `UNVERIFIED:` the production endpoint URL (commonly cited as `https://webgate.ec.europa.eu/tracesnt/ws/EUDRSubmissionServiceV1?wsdl`) — not confirmed against an official document in this research round.

*Sources: EC "EUDR API specifications for Operators – Conformance Test 2" v0.1 (2024-05-08); EC Expert Group presentation "Information System Progress" (2024-04-24), slides "API for EO"; live WSDL at the acceptance URL above. Verified 2026-08-20.*

## Sources

**Official (European Commission):**

- Regulation (EU) 2023/1115, consolidated text (Article 2(28), definition of geolocation): https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:02023R1115-20251226
- EUDR GeoJson File Description, v1.2, 2024-07-04 (EC EUDR IS Team; copy hosted by Le Commerce du Bois): https://www.lecommercedubois.org/files/upload/actualites/Commission_Europeenne/EUDR_-_GELOCATION_FILE_DESCRIPTION_1-2.pdf — earlier v1.0 copy at ATIBT: https://www.atibt.org/files/upload/newsletter/1_EUDR_-_Gelocation_file_description_1-0.pdf
- EUDR API specifications for Operators – Conformance Test 2, v0.1, 2024-05-08 (EC; copies at ATIBT and WKO): https://www.atibt.org/files/upload/newsletter/EUDR_-_API_EO_CF-test2_v0-1.pdf and https://www.wko.at/ktn/handel/eudr--api-eo-cf-test2-v0.1.pdf
- EC Expert Group presentation "Information System Progress", DG ENVIRONMENT, 2024-04-24 (EC transparency register): https://ec.europa.eu/transparency/expert-groups-register/core/api/front/document/104730/download
- EUDR acceptance WSDL (live): https://webgate.acceptance.ec.europa.eu/tracesnt-alpha/ws/EUDRSubmissionServiceV1?wsdl

**Secondary (corroboration only, not authoritative):**

- EUDR Geolocation Toolkit — format guide & free validator: https://www.eudrgeolocation.com/eudr-geolocation-format (references a "GeoJSON File Description v1.5, May 2025" not retrieved here; its claim that holes are "ignored" conflicts with official v1.2 — official text prevails)
- TraceX, EUDR geolocation requirements: https://tracextech.com/eudr-geolocation-requirements/
- Tanso, ERP–TRACES API integration notes: https://www.tanso.de/en/blog/integrating-your-erp-with-the-eudr-traces-api-challenges-and-modern-alternatives
