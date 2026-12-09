## Heritage Site

A `HeritageSite` is a designated cultural heritage site or pilot study area, modelled as
CIDOC-CRM **E27 Site** — a subclass of E26 Physical Feature that CRM defines as pieces of land
or sea floor (a palace complex, garden, protected landscape, archaeological zone).

This block profiles [`ogc.heritage.place`](../place): a `HeritageSite` *is* a JSON-FG
Feature. Geometry (a bounding polygon or representative point) stays at the top level under
`geometry`; CIDOC-CRM attributes are nested under `properties`. The same JSON-FG consequence
applies: `type` is fixed to `"Feature"`, so the required `properties.crmType` (fixed
`crm:E27_Site`, mapped to `rdf:type`) supplies the CRM class, and SHACL shapes target it.

Properties added by this block (beyond those inherited from `place`):

| Property | CRM mapping | Notes |
|---|---|---|
| `crmType` (required) | `rdf:type` | Fixed `crm:E27_Site` |
| `siteType` (required) | `crm:P2_has_type` (@id) | Controlled vocabulary URI, typically Getty AAT |
| `designation` | `crm:P1_is_identified_by` (nodes) | Repeatable `{reference, authority?, category?, uri?}` designations (e.g. LB31781, SM1870, UNESCO list number) |
| `theme` | `dct:subject` | Optional SKOS concept URIs (climate change, SDGs, threats) |
| `responsibleOrganisation` | `crm:P50_has_current_keeper` | Name or URI of the managing body |
| `rights` | `dct:rights` | Access/reuse rights URI (Creative Commons, rightsstatements.org) |

### Design note

Sub-zones within a site (garden partitions, protected buffer zones) are modelled as
[`ogc.heritage.place`](../place) records linked back to the site via `partOf`
(`crm:P89_falls_within`), not as nested `HeritageSite` records. The site itself is the
top-level boundary; the place hierarchy handles subdivision.

### Use cases

- **REQ-001** — Reggia di Venaria Reale overall pilot boundary (UNESCO WHC no. 823)
- **MT-03** — Villa Portelli garden as a named national monument (Heritage Malta)
- **REQ-018** — Venaria garden as a site-level entity (sub-zone linkage via `place`)

## HDTO alignment

Every instance requires `properties.hdtoType`, a fixed `const` of
`hdto:HC3_Tangible_Heritage_Entity`, mapped via `context.jsonld` directly to `rdf:type` — asserted
on a plain JSON-LD parse, no post-processing step needed. Like `heritage-object`, HC3 is a
superclass-compatible co-type of the CRM class (HC3 ⊑ E18, and E27 ⊑ E26 ⊑ E18); it is declared
directly so a plain JSON-LD parse asserts it.
