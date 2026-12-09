## Heritage Building

A `Building` is a principal building or architectural unit — a palace wing, chapel,
outbuilding, or villa — modelled as CIDOC-CRM **E22 Human-Made Object**. It profiles
[`ogc.heritage.heritage-object-feature`](../heritage-object-feature), inheriting the inventory
identifier, title, object type, materials and provenance fields (nested under `properties`),
and adds site containment, construction history, operational status, and an optional IFC GUID
for HBIM cross-referencing.

The building category is conveyed through `properties.objectType` pointing to a Getty AAT
architectural concept (e.g. `aat:300007733` *palace*). `properties.choType` is fixed to
`"HumanMadeObject"`, narrowing the parent's enum (a second alias to `@type`, alongside the fixed
`type: "Feature"`), so buildings are typed `crm:E22_Human-Made_Object` rather than the generic
E19 Physical Object.

Properties added by this block (all nested under `properties`):

| Property | CRM / standard mapping | Notes |
|---|---|---|
| `parentSite` | `crm:P46i_forms_part_of` (@id) | URI of the containing `heritage-site` |
| `constructionPeriod` | `dct:created` | ISO 8601 date/range or free text |
| `currentStatus` | `crm:P44_has_condition` | Operational/conservation status string |
| `responsibleOrganisation` | `crm:P50_has_current_keeper` | Managing body name or URI |
| `ifcGlobalId` | `crm:P1_is_identified_by` | IFC IfcBuilding GUID for HBIM linkage |

Geometry is inherited from `heritage-object-feature`: a top-level `geometry` (GeoJSON
Polygon/MultiPolygon ground plan, or omitted entirely), or `geometry: null` with a `topology`
reference into a shared/topological geometry (`ogc.geo.topo.features.topo-feature`).

### Design notes

The top-level `geometry` holds a **generalised** ground-level geometry for mapping and spatial
queries. Detailed BIM geometry lives in the IFC model, linked via `ifcGlobalId`.

[`architectural-space`](../architectural-space) records reference a `Building` via their
`parentBuilding` property (`crm:P46i_forms_part_of`).

### Use cases

- **REQ-002** — Galleria Grande and Sant'Uberto chapel at Reggia di Venaria
- **MT-01** — Villa Portelli main villa building with HBIM / Gaussian splat context

## HDTO alignment

Required `properties.hdtoType` (fixed `const` `hdto:HC3_Tangible_Heritage_Entity`), inherited from
[`heritage-object`](../heritage-object)'s `$defs/properties` via `heritage-object-feature` — see
that block's description for the full rationale. Maps via this block's own `context.jsonld`
directly to `rdf:type`, asserted on a plain JSON-LD parse with no post-processing step. The
companion validation shape is inherited from `heritage-object`'s `shapes.shacl`.
