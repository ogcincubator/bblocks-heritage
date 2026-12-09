## Heritage Object

A `HeritageObject` is the physical cultural heritage item itself — a painting, a building
element, a garden feature, a museum artefact, a fossil — modelled as a CIDOC-CRM
`E19_Physical_Object`.

## Choosing the CRM class

`E19 Physical Object` is the common parent of the two classes heritage objects actually fall
into, so this block is the generic base and `type` selects the class:

| `type` | CIDOC-CRM class | Use for | Profile |
|---|---|---|---|
| `HeritageObject` | `E19_Physical_Object` | physical items that are neither clearly human-made nor natural specimens | this block |
| `HumanMadeObject` | `E22_Human-Made_Object` | artworks, tools, furniture, architectural elements, buildings, rooms | [`human-made-object`](../human-made-object) |
| `NaturalSpecimen` | `E20_Biological_Object` | fossils, taxidermy, herbarium and zoological specimens | [`natural-specimen`](../natural-specimen) |

Prefer a profile over the bare `HeritageObject` whenever the class is known: E22 carries the
production-related CRM properties (E24 Physical Human-Made Thing), which E19 does not. CRM 7.1.3
renamed E22 from "Man-Made Object" to "Human-Made Object", and the IRI is now
`E22_Human-Made_Object`. CRM also allows an artificial object that
incorporates biological material (its own example is a Victorian butterfly frame) to be typed as
both E20 and E22; `type` selects a single class here, so such items are typed by their dominant
nature (a taxidermy mount is a `NaturalSpecimen`, a mounted-specimen display case a `HumanMadeObject`).
It is deliberately minimal: identity (`identifier`, `title`, optional `alternativeIdentifiers` and `alternativeTitles`), typing and material via Getty AAT
URIs, current location, and an optional persistent identifier. Everything else attaches to it by
reference:

- digital assets (images, 3D models, documents) point back to it via `isAbout` in
  [`digital-representation`](../digital-representation)
- sensor observations point to it (or a `place` derived from it) as their feature of interest
- conservation state is a [`condition-assessment`](../condition-assessment) record pointing at the
  object (`affectedObject`), not a property of the object
- provenance, events (production, restoration) and actors are modelled as separate, linked
  entities rather than embedded here, so the same object can accumulate history over time without
  growing an unbounded record.

## HDTO alignment

Every instance of this block is required to carry `hdtoType`, a fixed `const` of
`hdto:HC3_Tangible_Heritage_Entity` (ECCCH's Heritage Digital Twin Ontology, D7.1 v1.0/v1.1). It
maps via `context.jsonld` directly to `rdf:type`, alongside the CIDOC-CRM class selected by `type` — additive,
per D7.1 Figure 20's own worked example, which shows the same node typed as both classes at once.
This is asserted on a plain JSON-LD parse with no extra tooling: HC3 is a logical consequence of
the CIDOC-CRM type this block already declares (HC3 ⊑ crm:E18 Physical Thing, and E19, E20 and E22 are all ⊑ E18), and
the value never varies, but it's still declared as a required schema property — not inferred via a
post-processing step — so that any consumer doing a basic uplift (not just one that runs this
register's `semantic-uplift.yaml` steps) reliably gets the HDTO co-type. `building` and
`heritage-object-feature` inherit `hdtoType` from this block's own `$defs/properties`, so they
don't redeclare it. `architectural-space` inherits `hdtoType` the same way, so rooms and spaces are also
HC3 co-typed. Whether a room is independently "the" heritage entity or only a component of its
building is a partner (CRRS/Venaria) judgment call; the co-type is harmless either way.
