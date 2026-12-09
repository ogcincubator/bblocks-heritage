
# Heritage Human-Made Object (Schema)

`ogc.heritage.human-made-object` *v0.1*

A human-made physical heritage item (artwork, tool, furniture, architectural element), modelled as a CIDOC-CRM E22 Human-Made Object. Profile of heritage-object adding an optional production period.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

## Heritage Human-Made Object

A `HumanMadeObject` is a heritage object known to be made by people: an artwork, a tool, a piece
of furniture, a decorative object, an architectural element. It is a profile of
[`heritage-object`](../heritage-object) that fixes `type` to `HumanMadeObject`
(`crm:E22_Human-Made_Object`) and adds an optional `productionPeriod` (`dct:created`).

Why a profile rather than the generic base: `E22` is a subclass of `E24 Physical Human-Made
Thing`, the domain of the CRM production properties (`P108i was produced by`), which a plain
`E19 Physical Object` does not have. Buildings and architectural spaces are also E22; they reach
it through their own `choType` and do not need this block.

The sibling profile for fossils, taxidermy and other specimens is
[`natural-specimen`](../natural-specimen).

## Examples

### A catalogued fishing creel with production period (WHM)
A museum artefact typed as a human-made object, with an approximate production period.
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/object/fishing-creel-whm-1923-45",
  "type": "HumanMadeObject",
  "identifier": "WHM-1923.45",
  "title": "Fishing creel",
  "description": "A woven angler's creel, part of the West Highland Museum's fishing and sporting collection.",
  "productionPeriod": "1900/1930",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/human-made-object/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/object/fishing-creel-whm-1923-45",
  "type": "HumanMadeObject",
  "identifier": "WHM-1923.45",
  "title": "Fishing creel",
  "description": "A woven angler's creel, part of the West Highland Museum's fishing and sporting collection.",
  "productionPeriod": "1900/1930",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix dct: <http://purl.org/dc/terms/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .

<https://heritalise-eccch.eu/resource/object/fishing-creel-whm-1923-45> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E22_Human-Made_Object ;
    dct:created "1900/1930" ;
    crm:P102_has_title "Fishing creel" ;
    crm:P1_is_identified_by "WHM-1923.45" ;
    crm:P3_has_note "A woven angler's creel, part of the West Highland Museum's fishing and sporting collection." .


```


### A minimal human-made object (HHAS)
Only `id`, `type`, `identifier`, `title` and the HDTO co-type are required.
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/object/herring-barrel-hhas-001",
  "type": "HumanMadeObject",
  "identifier": "HHAS-001",
  "title": "Herring barrel",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/human-made-object/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/object/herring-barrel-hhas-001",
  "type": "HumanMadeObject",
  "identifier": "HHAS-001",
  "title": "Herring barrel",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .

<https://heritalise-eccch.eu/resource/object/herring-barrel-hhas-001> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E22_Human-Made_Object ;
    crm:P102_has_title "Herring barrel" ;
    crm:P1_is_identified_by "HHAS-001" .


```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: Heritage Human-Made Object
description: 'A human-made physical heritage item (artwork, tool, furniture, decorative
  object, architectural

  element...), modelled as a CIDOC-CRM E22 Human-Made Object. Profiles

  ogc.heritage.heritage-object: it fixes `type` to `HumanMadeObject` and adds an optional

  production period. Use it instead of the generic E19 base whenever the object is
  known to be

  human-made; E22 is a subclass of E24 Physical Human-Made Thing, the domain of the
  CRM

  production properties.

  '
allOf:
- $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-object/schema.yaml
- type: object
  required:
  - type
  properties:
    type:
      const: HumanMadeObject
      description: Fixed type token (maps to crm:E22_Human-Made_Object).
    productionPeriod:
      type: string
      description: Date or date range of production, ISO 8601 or free text (e.g. "1900/1930",
        "late 19th century"). Maps to dct:created.
      x-jsonld-id: http://purl.org/dc/terms/created
x-jsonld-prefixes:
  dct: http://purl.org/dc/terms/
x-bblocks-metadata:
  itemIdentifier: ogc.heritage.human-made-object
  register: https://ogcincubator.github.io/bblocks-heritage/build/register.json
  version: '0.1'
  dateOfLastChange: '2026-12-09'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/human-made-object/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/human-made-object/schema.yaml)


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
    "productionPeriod": "dct:created",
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
[context.jsonld](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/human-made-object/context.jsonld)

## Sources

* [CIDOC-CRM E22 Human-Made Object](https://cidoc-crm.org/html/cidoc_crm_v7.1.3.html#E22)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-heritage](https://github.com/ogcincubator/bblocks-heritage)
* Path: `_sources/human-made-object`

