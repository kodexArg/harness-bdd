---
title: EUDR Regulation Core — Regulation (EU) 2023/1115
description: Verified core facts of the EU Deforestation Regulation (scope, geolocation duty, polygon rule, definitions, application dates, geometry quality) as binding law for GeoJSON PlayGround.
version: v0.1.0
updated: 2026-08-20
---

# EUDR — Regulation (EU) 2023/1115, core rules

> How to use this file: this is **binding project law** for all GeoJSON/EUDR work in this repository. Every rule below cites its official source. Anything marked `UNVERIFIED:` MUST NOT be treated as law until confirmed from an official source.
>
> Companion: [[eudr-02-geojson-submission]] (Information System format rules). Index: `eudr/README.md`. Enforced as behavior law by [[BDD]].

The base act is Regulation (EU) 2023/1115 of 31 May 2023, in force since 29 June 2023, amended by Regulation (EU) 2024/3234 (first postponement) and Regulation (EU) 2025/2650 of 19 December 2025 (second postponement + simplification). Always read the consolidated text of 26 December 2025. (Source: EUR-Lex consolidated text 02023R1115, https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:02023R1115-20251226 — verified 2026-08-20)

## 1. Scope: covered commodities and products (Annex I)

- The regulation covers exactly seven relevant commodities: **cattle, cocoa, coffee, oil palm, rubber, soya and wood**. (Source: EUR-Lex Art. 1(1) and Art. 2(1), https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:02023R1115-20251226 — verified 2026-08-20)
- Covered "relevant products" are the goods listed in Annex I per commodity, identified by Combined Nomenclature (CN/HS) codes. Do NOT extend scope beyond the Annex I codes. (Source: EUR-Lex Art. 2(2) + Annex I, same URL — verified 2026-08-20)
- Annex I examples per commodity (non-exhaustive):
  - Cattle: live cattle (0102 21, 0102 29), beef (ex 0201, ex 0202), edible offal (ex 0206 10/22/29), prepared meat (ex 1602 50), hides and leather (ex 4101, ex 4104, ex 4107).
  - Cocoa: beans (1801), shells/husks (1802), paste (1803), butter/fat/oil (1804), powder (1805), chocolate (1806).
  - Coffee: coffee in any form, incl. husks and substitutes containing coffee (0901).
  - Oil palm: palm nuts/kernels (1207 10), palm oil (1511), palm kernel oil (1513 21/29), oilcake (2306 60), glycerol (ex 2905 45), palmitic/stearic acid and derivatives (2915 70/90, 3823 11/12/19/70).
  - Rubber: natural rubber (4001) and articles incl. compounded rubber (ex 4005), tyres (ex 4011), retreaded/used tyres (ex 4012).
  - Soya: soya beans (1201), flour/meal (1208 10), oil (1507), oilcake (2304).
  - Wood: fuel wood (4401), charcoal (4402), wood in the rough (4403), sawn wood (4407), veneer sheets (4408), particle board (4410), fibreboard (4411), and further wood, furniture, pulp and paper codes.
  (Source: EUR-Lex Annex I, same URL — verified 2026-08-20)
- Annex I goods made entirely from waste that has completed its lifecycle are out of scope (except manufacturing by-products). (Source: EUR-Lex Annex I introductory text, same URL — verified 2026-08-20)

## 2. The geolocation duty (Articles 3, 4, 9)

- Do NOT place or export a relevant product unless it is (a) deforestation-free, (b) produced in accordance with the relevant legislation of the country of production, and (c) covered by a due diligence statement (DDS) or a simplified declaration. (Source: EUR-Lex Art. 3 as amended by Reg. 2025/2650, https://eur-lex.europa.eu/eli/reg/2025/2650/oj/eng — verified 2026-08-20)
- The operator MUST submit the DDS via the Information System (Art. 33) BEFORE placing the product on the market or exporting it. (Source: EUR-Lex Art. 4(2), consolidated text — verified 2026-08-20)
- The DDS MUST include the geolocation of **all plots of land** where the commodities were produced, plus the date or time range of production. If commodities come from several plots, include every plot. (Source: EUR-Lex Art. 9(1)(d), consolidated text — verified 2026-08-20)
- For cattle products, the geolocation refers to all **establishments** where the cattle were kept (not plots). For all other Annex I products, it refers to plots of land. (Source: EUR-Lex Art. 9(1)(d), consolidated text — verified 2026-08-20)
- Any deforestation or forest degradation on a declared plot automatically disqualifies ALL commodities and products from that plot. (Source: EUR-Lex Art. 9(1)(d), consolidated text — verified 2026-08-20)
- Exception: micro or small primary operators (Art. 2(15a)) may replace geolocation with the postal address of the plots/establishment in their one-time simplified declaration (Art. 4a). (Source: EUR-Lex Art. 4a(5), Reg. 2025/2650 — verified 2026-08-20)

## 3. Plot, polygon rule, and coordinate precision (Art. 2(27)–(28))

- A **plot of land** is land within a single real-estate property (per the law of the country of production) with sufficiently homogeneous conditions to allow evaluation of the aggregate deforestation/forest-degradation risk of the commodities produced on it. (Source: EUR-Lex Art. 2(27), consolidated text — verified 2026-08-20)
- Every geolocation MUST use latitude/longitude coordinates with **at least six decimal digits**. (Source: EUR-Lex Art. 2(28), consolidated text — verified 2026-08-20)
- A plot **larger than 4 hectares** used for production of commodities other than cattle MUST be submitted as a **polygon** with enough latitude/longitude points to describe the perimeter of the plot. (Source: EUR-Lex Art. 2(28), consolidated text — verified 2026-08-20)
- A plot of 4 ha or smaller MAY be a single latitude/longitude point or a polygon. (Source: Commission FAQ v5 (April 2026), FAQ 1.1 and 1.8, https://environment.ec.europa.eu/document/download/744919a7-8650-4850-89ad-a597268cd69e_en?filename=FAQ-UPDATE-5th-Iteration%20FINAL.pdf — verified 2026-08-20)
- Cattle establishments: a single point suffices; no polygons required. (Source: Commission FAQ v5, FAQ 1.8, same URL — verified 2026-08-20)
- One polygon MUST describe ONE single plot of land (whether contiguous or not). Never use one polygon to enclose an area that only partly contains production plots. Multiple plots = multiple polygons in one DDS. (Source: Commission FAQ v5, FAQ 1.14, same URL — verified 2026-08-20)
- Do NOT describe a plot as a central point plus circumference/radius; that is neither required nor accepted. (Source: Commission FAQ v5, FAQ 1.16, same URL — verified 2026-08-20)

## 4. Definitions that matter geometrically (Art. 2)

- **Deforestation**: conversion of forest to agricultural use, whether human-induced or not. (Source: EUR-Lex Art. 2(3), consolidated text — verified 2026-08-20)
- **Forest**: land > 0.5 ha with trees > 5 m and canopy cover > 10 % (or trees able to reach those thresholds in situ), excluding land predominantly under agricultural or urban use. (Source: EUR-Lex Art. 2(4), consolidated text — verified 2026-08-20)
- **Deforestation-free cut-off date**: commodities must be produced on land NOT subject to deforestation **after 31 December 2020**; wood must additionally be harvested without inducing forest degradation after 31 December 2020. (Source: EUR-Lex Art. 2(13), consolidated text — verified 2026-08-20)
- **Forest degradation**: conversion of primary/naturally regenerating forest into plantation forest or other wooded land, or of primary forest into planted forest. (Source: EUR-Lex Art. 2(7), consolidated text — verified 2026-08-20)
- The regulation does not apply to products produced before 29 June 2023 (entry into force); for cattle the relevant production date is the date of birth. (Source: EUR-Lex Art. 1(2); Commission FAQ v5, FAQ 8.3 — verified 2026-08-20)

## 5. Current application dates (after both delays)

- The substantive obligations apply from **30 December 2026** for large and medium-sized operators and for all downstream operators and traders. (Source: EUR-Lex Art. 38(2) as amended by Reg. (EU) 2025/2650; Commission FAQ v5, FAQ 8.1; DG Trade Access2Markets notice, https://trade.ec.europa.eu/access-to-markets/en/news/delay-until-december-2026-and-other-developments-implementation-eudr-regulation — verified 2026-08-20)
- Micro and small enterprises (natural persons and micro/small undertakings) apply from **30 June 2027** — except for products covered by the repealed EU Timber Regulation (No 995/2010) annex, for which the 30 December 2026 date holds. (Source: EUR-Lex Art. 38(3) as amended by Reg. 2025/2650; Commission FAQ v5, FAQ 8.1 — verified 2026-08-20)
- Timeline of delays: original application 30 December 2024 → Regulation (EU) 2024/3234 postponed to 30 December 2025 (large) / 30 June 2026 (micro/small) → Regulation (EU) 2025/2650 (OJ 23 December 2025) postponed to the dates above. (Source: Reg. 2025/2650 recital (13), https://eur-lex.europa.eu/eli/reg/2025/2650/oj/eng — verified 2026-08-20)

## 6. Polygon geometry quality and file format

Verified from official sources:

- The Information System accepts geolocation upload **only in GeoJSON format** (file upload; manual entry also possible). (Source: Commission FAQ v5, FAQ 7.8 and 7.26 — verified 2026-08-20)
- The Information System supports **WGS-84 coordinates, EPSG:4326**. Use decimal degrees. (Source: Commission FAQ v5, FAQ 7.8 — verified 2026-08-20)
- There is no minimum or maximum plot size in the regulation; the total declaration file MUST NOT exceed **25 MB** (> 1 million points/vertices fit within it). (Source: Commission FAQ v5, FAQ 1.7 and 7.16 — verified 2026-08-20)
- Polygon simplification is acceptable (e.g., corner points only on straight sides) as long as the geometry remains a legitimate, complete representation of the perimeter. (Source: Commission FAQ v5, FAQ 7.16 — verified 2026-08-20)
- The Information System validates the number of decimal digits on upload and pads coordinates with fewer than 6 decimals with zeroes; provide ≥ 6 decimals anyway. (Source: Commission FAQ v5, FAQ 7.17 — verified 2026-08-20)
- Declare geolocation separately per country of production; one DDS may hold up to 200 product lines and 10 000 production places. (Source: Commission FAQ v5, FAQ 7.12 and 7.13 — verified 2026-08-20)

NOT established in any official source consulted:

- **RESOLVED — see [[eudr-02-geojson-submission]] §3 and §6.** Closed rings (first = last), no self-intersecting rings, and forbidden interior rings (holes) are official Information System rules, verified against the EC "EUDR GeoJson File Description" v1.2 — the very document FAQ 7.16 footnote 15 points to. Note their tier: they are Information System format rules, not EUR-Lex article text.
- `UNVERIFIED:` Whether the regulation mandates a specific CRS in the legal text itself (the WGS-84/EPSG:4326 requirement above comes from Commission FAQ 7.8 on the Information System, not from the regulation text).

## Sources

- Consolidated regulation text (26.12.2025): https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:02023R1115-20251226
- Original act, OJ version: https://eur-lex.europa.eu/eli/reg/2023/1115/oj/eng
- Amending Regulation (EU) 2025/2650 (delay + simplification): https://eur-lex.europa.eu/eli/reg/2025/2650/oj/eng
- Amending Regulation (EU) 2024/3234 (first postponement): referenced in Reg. 2025/2650 recital (13); EUR-Lex CELEX 32024R3234
- Commission FAQ, version 5 (April 2026): https://environment.ec.europa.eu/document/download/744919a7-8650-4850-89ad-a597268cd69e_en?filename=FAQ-UPDATE-5th-Iteration%20FINAL.pdf
- DG Trade Access2Markets notice on the 2025 delay: https://trade.ec.europa.eu/access-to-markets/en/news/delay-until-december-2026-and-other-developments-implementation-eudr-regulation
