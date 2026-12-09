
# Heritage Object (Schema)

`ogc.heritage.heritage-object` *v0.4*

A physical cultural heritage item — an artwork, building element, garden feature, museum object or natural-history specimen — modelled as a CIDOC-CRM E19 Physical Object, with E22 Human-Made Object and E20 Biological Object selectable through profiles.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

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

## Examples

### A catalogued painting with type, material and location
A ceiling painting from the Reggia di Venaria's Great Gallery, typed and materialised with Getty AAT concepts and linked to a place.
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/object/great-gallery-painting-014",
  "type": "HumanMadeObject",
  "identifier": "RV-GG-014",
  "title": "Allegorical ceiling painting, Great Gallery",
  "objectType": "http://vocab.getty.edu/aat/300033618",
  "material": [
    "http://vocab.getty.edu/aat/300014078"
  ],
  "currentLocation": "https://heritalise-eccch.eu/resource/place/great-gallery",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-object/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/object/great-gallery-painting-014",
  "type": "HumanMadeObject",
  "identifier": "RV-GG-014",
  "title": "Allegorical ceiling painting, Great Gallery",
  "objectType": "http://vocab.getty.edu/aat/300033618",
  "material": [
    "http://vocab.getty.edu/aat/300014078"
  ],
  "currentLocation": "https://heritalise-eccch.eu/resource/place/great-gallery",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .

<https://heritalise-eccch.eu/resource/object/great-gallery-painting-014> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E22_Human-Made_Object ;
    crm:P102_has_title "Allegorical ceiling painting, Great Gallery" ;
    crm:P1_is_identified_by "RV-GG-014" ;
    crm:P2_has_type <http://vocab.getty.edu/aat/300033618> ;
    crm:P45_consists_of <http://vocab.getty.edu/aat/300014078> ;
    crm:P53_has_former_or_current_location <https://heritalise-eccch.eu/resource/place/great-gallery> .


```


### A minimal record with only the required properties
Only `identifier` and `title` are required — everything else can be added incrementally as it becomes available, which matches the legacy-archive migration scenario in UC-V-3.
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/object/fishing-creel-whm-1923-45",
  "type": "HumanMadeObject",
  "identifier": "WHM-1923.45",
  "title": "Fishing creel",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-object/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/object/fishing-creel-whm-1923-45",
  "type": "HumanMadeObject",
  "identifier": "WHM-1923.45",
  "title": "Fishing creel",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .

<https://heritalise-eccch.eu/resource/object/fishing-creel-whm-1923-45> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E22_Human-Made_Object ;
    crm:P102_has_title "Fishing creel" ;
    crm:P1_is_identified_by "WHM-1923.45" .


```


### Architectural component with parent space and materials (CRRS-004)
A load-bearing vault section within the Reggia di Venaria north gallery, typed as an architectural element (Getty AAT), with masonry and fresco materials and linked to its containing interior space via `parentSpace` (crm:P46i_forms_part_of). Covers CRRS-004 (architectural components of the built fabric).
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/object/north-vault-bay-3",
  "type": "HumanMadeObject",
  "identifier": "RV-ARCH-NV-003",
  "title": "North gallery vault, bay 3",
  "objectType": "http://vocab.getty.edu/aat/300002862",
  "material": [
    "http://vocab.getty.edu/aat/300010439",
    "http://vocab.getty.edu/aat/300014130"
  ],
  "parentSpace": "https://heritalise-eccch.eu/resource/space/north-gallery",
  "description": "Decorated barrel vault section in the north gallery, third bay from the entrance. Load-bearing masonry with fresco decoration, exhibiting moisture ingress at the crown.",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-object/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/object/north-vault-bay-3",
  "type": "HumanMadeObject",
  "identifier": "RV-ARCH-NV-003",
  "title": "North gallery vault, bay 3",
  "objectType": "http://vocab.getty.edu/aat/300002862",
  "material": [
    "http://vocab.getty.edu/aat/300010439",
    "http://vocab.getty.edu/aat/300014130"
  ],
  "parentSpace": "https://heritalise-eccch.eu/resource/space/north-gallery",
  "description": "Decorated barrel vault section in the north gallery, third bay from the entrance. Load-bearing masonry with fresco decoration, exhibiting moisture ingress at the crown.",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .

<https://heritalise-eccch.eu/resource/object/north-vault-bay-3> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E22_Human-Made_Object ;
    crm:P102_has_title "North gallery vault, bay 3" ;
    crm:P1_is_identified_by "RV-ARCH-NV-003" ;
    crm:P2_has_type <http://vocab.getty.edu/aat/300002862> ;
    crm:P3_has_note "Decorated barrel vault section in the north gallery, third bay from the entrance. Load-bearing masonry with fresco decoration, exhibiting moisture ingress at the crown." ;
    crm:P45_consists_of <http://vocab.getty.edu/aat/300010439>,
        <http://vocab.getty.edu/aat/300014130> ;
    crm:P46i_forms_part_of <https://heritalise-eccch.eu/resource/space/north-gallery> .


```


### Movable heritage object with movement history and threshold link (CRRS-016, HM-04)
A historical tapestry from the Reggia di Venaria — a movable item catalogued with object type (Getty AAT), fibre materials, its current storage location, a sequence of PROV-O movement events, and a link to the applicable climate threshold record. Covers CRRS-016 (movable furniture / decorative objects) and HM-04 (Malta movable heritage items with environmental thresholds).
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/object/venaria-tapestry-hunt-04",
  "type": "HumanMadeObject",
  "identifier": "RV-MOV-TAP-004",
  "title": "Royal Hunt tapestry no. 4",
  "objectType": "http://vocab.getty.edu/aat/300205002",
  "material": [
    "http://vocab.getty.edu/aat/300014224",
    "http://vocab.getty.edu/aat/300011727"
  ],
  "currentLocation": "https://heritalise-eccch.eu/resource/space/storage-wing-b",
  "movementHistory": [
    "https://heritalise-eccch.eu/resource/event/tapestry-relocation-2021",
    "https://heritalise-eccch.eu/resource/event/tapestry-treatment-2019"
  ],
  "conservationThresholdLink": "https://heritalise-eccch.eu/resource/threshold/textile-climate-rh",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-object/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/object/venaria-tapestry-hunt-04",
  "type": "HumanMadeObject",
  "identifier": "RV-MOV-TAP-004",
  "title": "Royal Hunt tapestry no. 4",
  "objectType": "http://vocab.getty.edu/aat/300205002",
  "material": [
    "http://vocab.getty.edu/aat/300014224",
    "http://vocab.getty.edu/aat/300011727"
  ],
  "currentLocation": "https://heritalise-eccch.eu/resource/space/storage-wing-b",
  "movementHistory": [
    "https://heritalise-eccch.eu/resource/event/tapestry-relocation-2021",
    "https://heritalise-eccch.eu/resource/event/tapestry-treatment-2019"
  ],
  "conservationThresholdLink": "https://heritalise-eccch.eu/resource/threshold/textile-climate-rh",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .
@prefix prov: <http://www.w3.org/ns/prov#> .

<https://heritalise-eccch.eu/resource/object/venaria-tapestry-hunt-04> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E22_Human-Made_Object ;
    crm:P102_has_title "Royal Hunt tapestry no. 4" ;
    crm:P1_is_identified_by "RV-MOV-TAP-004" ;
    crm:P2_has_type <http://vocab.getty.edu/aat/300205002> ;
    crm:P45_consists_of <http://vocab.getty.edu/aat/300011727>,
        <http://vocab.getty.edu/aat/300014224> ;
    crm:P53_has_former_or_current_location <https://heritalise-eccch.eu/resource/space/storage-wing-b> ;
    prov:wasUsedBy <https://heritalise-eccch.eu/resource/event/tapestry-relocation-2021>,
        <https://heritalise-eccch.eu/resource/event/tapestry-treatment-2019> .


```


### Garden sculpture / fountain with Getty AAT type (CRRS-021)
The Fountain of Diana in the Reggia di Venaria gardens, typed as a fountain (Getty AAT), constructed in stone, linked to the garden heritage site, and minted with a persistent W3ID. Covers CRRS-021 (garden sculptures and landscape objects).
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/object/diana-fountain",
  "type": "HumanMadeObject",
  "identifier": "RV-GARD-FNT-001",
  "title": "Fountain of Diana, central garden axis",
  "objectType": "http://vocab.getty.edu/aat/300006858",
  "material": [
    "http://vocab.getty.edu/aat/300011443"
  ],
  "currentLocation": "https://heritalise-eccch.eu/resource/site/reggia-di-venaria",
  "persistentIdentifier": "https://w3id.org/heritalise/obj/RV-GARD-FNT-001",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-object/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/object/diana-fountain",
  "type": "HumanMadeObject",
  "identifier": "RV-GARD-FNT-001",
  "title": "Fountain of Diana, central garden axis",
  "objectType": "http://vocab.getty.edu/aat/300006858",
  "material": [
    "http://vocab.getty.edu/aat/300011443"
  ],
  "currentLocation": "https://heritalise-eccch.eu/resource/site/reggia-di-venaria",
  "persistentIdentifier": "https://w3id.org/heritalise/obj/RV-GARD-FNT-001",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .

<https://heritalise-eccch.eu/resource/object/diana-fountain> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E22_Human-Made_Object ;
    crm:P102_has_title "Fountain of Diana, central garden axis" ;
    crm:P1_is_identified_by <https://w3id.org/heritalise/obj/RV-GARD-FNT-001>,
        "RV-GARD-FNT-001" ;
    crm:P2_has_type <http://vocab.getty.edu/aat/300006858> ;
    crm:P45_consists_of <http://vocab.getty.edu/aat/300011443> ;
    crm:P53_has_former_or_current_location <https://heritalise-eccch.eu/resource/site/reggia-di-venaria> .


```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: Heritage Object
description: 'A physical cultural heritage item (artwork, building element, garden
  feature, museum object,

  natural-history specimen...), modelled as a CIDOC-CRM E19 Physical Object. The more
  specific

  CRM class is chosen with `type`: `HeritageObject` (E19, the generic default), `HumanMadeObject`

  (E22 Human-Made Object) or `NaturalSpecimen` (E20 Biological Object); see the `human-made-object`

  and `natural-specimen` profiles.

  '
$defs:
  properties:
    type: object
    properties:
      identifier:
        type: string
        description: A local catalogue or inventory number (CIDOC-CRM P1_is_identified_by).
        x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P1_is_identified_by
      title:
        type: string
        description: 'A human-readable title or name for the object (CIDOC-CRM P102_has_title).
          Required: when no name is recorded, use the identifier or code as the label
          rather than an invented placeholder.'
        x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P102_has_title
      alternativeIdentifiers:
        type: array
        description: 'Further identifiers of the same object (formal code, legacy
          or source codes), as strings (CIDOC-CRM P1_is_identified_by). Keep codes
          as text: leading zeros are significant.'
        items:
          type: string
          minLength: 1
        x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P1_is_identified_by
        x-jsonld-container: '@set'
      alternativeTitles:
        type: array
        description: Further titles or names, each with an optional BCP 47 language
          tag, for objects known under several names (CIDOC-CRM P102_has_title).
        items:
          type: object
          required:
          - value
          properties:
            value:
              type: string
              minLength: 1
              x-jsonld-id: '@value'
            language:
              type: string
              description: BCP 47 language tag, e.g. "it" or "en".
              x-jsonld-id: '@language'
        x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P102_has_title
        x-jsonld-container: '@set'
      description:
        type: string
        description: Free-text description or curatorial note (CIDOC-CRM P3_has_note).
        x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P3_has_note
      objectType:
        type: string
        format: uri
        description: The type of object, typically a Getty AAT concept URI (CIDOC-CRM
          P2_has_type).
        x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P2_has_type
        x-jsonld-type: '@id'
      material:
        type: array
        description: Materials the object consists of, typically Getty AAT concept
          URIs (CIDOC-CRM P45_consists_of).
        items:
          type: string
          format: uri
        x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P45_consists_of
        x-jsonld-type: '@id'
        x-jsonld-container: '@set'
      currentLocation:
        type: string
        format: uri
        description: URI of the place where the object is currently or was last located
          (CIDOC-CRM P53_has_former_or_current_location).
        x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P53_has_former_or_current_location
        x-jsonld-type: '@id'
      persistentIdentifier:
        type: string
        format: uri
        description: A persistent identifier (e.g. ARK, DOI, Handle) minted for this
          object.
        x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P1_is_identified_by
        x-jsonld-type: '@id'
      dimensions:
        type: string
        description: Overall dimensions with units, free text (e.g. "120 x 80 x 15
          cm"). Maps to dct:extent.
        x-jsonld-id: http://purl.org/dc/terms/extent
      culturalSignificance:
        type: string
        description: Statement of the object's cultural or heritage significance.
          Maps to dct:description, kept distinct from `description` (crm:P3_has_note).
        x-jsonld-id: http://purl.org/dc/terms/description
      theme:
        type: array
        description: Themes the object is associated with (e.g. climate change, decolonization,
          a Sustainable Development Goal), as SKOS concept URIs. Maps to dct:subject.
        items:
          type: string
          format: uri
        x-jsonld-id: http://purl.org/dc/terms/subject
        x-jsonld-type: '@id'
        x-jsonld-container: '@set'
      hdtoType:
        type: string
        const: hdto:HC3_Tangible_Heritage_Entity
        description: "Fixed HDTO co-type (ECCCH Heritage Digital Twin Ontology, D7.1).
          Maps via context directly to rdf:type, alongside the CIDOC-CRM class selected
          by `type` \u2014 additive, not a replacement (D7.1 Figure 20's own worked
          example shows the same node typed as both classes at once). Required so
          every valid instance is HDTO-typed on a plain JSON-LD parse, with no extra
          post-processing step needed."
        x-jsonld-id: http://www.w3.org/1999/02/22-rdf-syntax-ns#type
        x-jsonld-type: '@id'
    required:
    - identifier
    - title
    - hdtoType
type: object
allOf:
- type: object
  properties:
    id:
      type: string
      format: uri
      description: The persistent or local URI identifying this object.
      x-jsonld-id: '@id'
    type:
      enum:
      - HeritageObject
      - HumanMadeObject
      - NaturalSpecimen
      description: 'CIDOC-CRM class of the object: HeritageObject maps to crm:E19_Physical_Object
        (generic, use when the object is neither clearly human-made nor a natural
        specimen), HumanMadeObject to crm:E22_Human-Made_Object and NaturalSpecimen
        to crm:E20_Biological_Object. Profiles narrow this to a single value.'
      x-jsonld-id: '@type'
  required:
  - id
  - type
- $ref: '#/$defs/properties'
x-jsonld-extra-terms:
  HeritageObject: http://www.cidoc-crm.org/cidoc-crm/E19_Physical_Object
  HumanMadeObject: http://www.cidoc-crm.org/cidoc-crm/E22_Human-Made_Object
  NaturalSpecimen: http://www.cidoc-crm.org/cidoc-crm/E20_Biological_Object
  parentSpace:
    x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P46i_forms_part_of
    x-jsonld-type: '@id'
  movementHistory:
    x-jsonld-id: http://www.w3.org/ns/prov#wasUsedBy
    x-jsonld-type: '@id'
    x-jsonld-container: '@set'
x-jsonld-prefixes:
  crm: http://www.cidoc-crm.org/cidoc-crm/
  rdf: http://www.w3.org/1999/02/22-rdf-syntax-ns#
  dct: http://purl.org/dc/terms/
  prov: http://www.w3.org/ns/prov#
  hdto: http://isl.ics.forth.gr/ontology/echoes/
x-bblocks-metadata:
  itemIdentifier: ogc.heritage.heritage-object
  register: https://ogcincubator.github.io/bblocks-heritage/build/register.json
  version: '0.4'
  dateOfLastChange: '2026-12-09'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-object/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-object/schema.yaml)


# JSON-LD Context

```jsonld
{
  "@context": {
    "id": "@id",
    "type": "@type",
    "identifier": "crm:P1_is_identified_by",
    "title": "crm:P102_has_title",
    "alternativeIdentifiers": {
      "@id": "crm:P1_is_identified_by",
      "@container": "@set"
    },
    "alternativeTitles": {
      "@context": {
        "value": "@value",
        "language": "@language"
      },
      "@id": "crm:P102_has_title",
      "@container": "@set"
    },
    "description": "crm:P3_has_note",
    "objectType": {
      "@id": "crm:P2_has_type",
      "@type": "@id"
    },
    "material": {
      "@id": "crm:P45_consists_of",
      "@type": "@id",
      "@container": "@set"
    },
    "currentLocation": {
      "@id": "crm:P53_has_former_or_current_location",
      "@type": "@id"
    },
    "persistentIdentifier": {
      "@id": "crm:P1_is_identified_by",
      "@type": "@id"
    },
    "dimensions": "dct:extent",
    "culturalSignificance": "dct:description",
    "theme": {
      "@id": "dct:subject",
      "@type": "@id",
      "@container": "@set"
    },
    "hdtoType": {
      "@id": "rdf:type",
      "@type": "@id"
    },
    "HeritageObject": "crm:E19_Physical_Object",
    "HumanMadeObject": "crm:E22_Human-Made_Object",
    "NaturalSpecimen": "crm:E20_Biological_Object",
    "parentSpace": {
      "@id": "crm:P46i_forms_part_of",
      "@type": "@id"
    },
    "movementHistory": {
      "@id": "prov:wasUsedBy",
      "@type": "@id",
      "@container": "@set"
    },
    "crm": "http://www.cidoc-crm.org/cidoc-crm/",
    "rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#",
    "dct": "http://purl.org/dc/terms/",
    "prov": "http://www.w3.org/ns/prov#",
    "hdto": "http://isl.ics.forth.gr/ontology/echoes/",
    "@version": 1.1
  }
}
```

You can find the full JSON-LD context here:
[context.jsonld](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-object/context.jsonld)

## Sources

* [CIDOC-CRM](https://www.cidoc-crm.org/)
* [ECHOES D7.1 "The Digital Commons" v1.0 (HDTO)](https://zenodo.org/records/20445938)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-heritage](https://github.com/ogcincubator/bblocks-heritage)
* Path: `_sources/heritage-object`

