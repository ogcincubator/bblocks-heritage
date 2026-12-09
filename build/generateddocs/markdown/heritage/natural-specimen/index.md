
# Heritage Natural Specimen (Schema)

`ogc.heritage.natural-specimen` *v0.1*

A natural-history specimen (fossil, taxidermy mount, herbarium or zoological specimen), modelled as a CIDOC-CRM E20 Biological Object. Profile of heritage-object adding scientific name and geological age.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

## Heritage Natural Specimen

A `NaturalSpecimen` is a natural-history item held as heritage: a fossil, a taxidermy mount, a
herbarium sheet, a zoological specimen. It is a profile of [`heritage-object`](../heritage-object)
that fixes `type` to `NaturalSpecimen` (`crm:E20_Biological_Object`) and adds an optional
`scientificName` (`dwc:scientificName`, Darwin Core) and `geologicalAge` (`dct:temporal`).

CIDOC-CRM 7.1.3 defines E20 as items "which live, have lived, or are natural products of or from
living organisms", so fossils and preserved animal remains qualify. Mineral and other
non-biological geological specimens do not: type those with the generic `HeritageObject` base.
Taxidermy mounts are human-prepared but are treated here as natural specimens; CRM allows an item
to be both E20 and E22, but `type` selects one class, so the dominant nature wins.

Motivated by the Timespan Museum (HHAS, about 250 Jurassic fossils) and the West Highland Museum
(WHM, Natural World taxidermy collection) requirements.

## Examples

### A Jurassic ammonite fossil (HHAS)
A fossil from the Helmsdale to Brora Jurassic coast, with scientific name at order level and a geological age.
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/object/ammonite-hhas-fossil-001",
  "type": "NaturalSpecimen",
  "identifier": "HHAS-FOSSIL-001",
  "title": "Ammonite",
  "description": "Jurassic ammonite from the East Sutherland coast, one of about 250 fossil specimens in the Timespan collection.",
  "scientificName": "Ammonoidea",
  "geologicalAge": "Upper Jurassic, 150-160 Ma",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/natural-specimen/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/object/ammonite-hhas-fossil-001",
  "type": "NaturalSpecimen",
  "identifier": "HHAS-FOSSIL-001",
  "title": "Ammonite",
  "description": "Jurassic ammonite from the East Sutherland coast, one of about 250 fossil specimens in the Timespan collection.",
  "scientificName": "Ammonoidea",
  "geologicalAge": "Upper Jurassic, 150-160 Ma",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix dct: <http://purl.org/dc/terms/> .
@prefix dwc: <http://rs.tdwg.org/dwc/terms/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .

<https://heritalise-eccch.eu/resource/object/ammonite-hhas-fossil-001> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E20_Biological_Object ;
    dct:temporal "Upper Jurassic, 150-160 Ma" ;
    dwc:scientificName "Ammonoidea" ;
    crm:P102_has_title "Ammonite" ;
    crm:P1_is_identified_by "HHAS-FOSSIL-001" ;
    crm:P3_has_note "Jurassic ammonite from the East Sutherland coast, one of about 250 fossil specimens in the Timespan collection." .


```


### A taxidermy mount (WHM)
A taxidermy mount from the Natural World room, typed as a natural specimen, with scientific name and no geological age.
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/object/red-deer-mount-whm-nat-001",
  "type": "NaturalSpecimen",
  "identifier": "WHM-NAT-001",
  "title": "Red deer stag, taxidermy mount",
  "scientificName": "Cervus elaphus",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/natural-specimen/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/object/red-deer-mount-whm-nat-001",
  "type": "NaturalSpecimen",
  "identifier": "WHM-NAT-001",
  "title": "Red deer stag, taxidermy mount",
  "scientificName": "Cervus elaphus",
  "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix dwc: <http://rs.tdwg.org/dwc/terms/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .

<https://heritalise-eccch.eu/resource/object/red-deer-mount-whm-nat-001> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E20_Biological_Object ;
    dwc:scientificName "Cervus elaphus" ;
    crm:P102_has_title "Red deer stag, taxidermy mount" ;
    crm:P1_is_identified_by "WHM-NAT-001" .


```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: Heritage Natural Specimen
description: 'A natural-history specimen (fossil, taxidermy mount, herbarium sheet,
  zoological specimen),

  modelled as a CIDOC-CRM E20 Biological Object. Profiles ogc.heritage.heritage-object:
  it fixes

  `type` to `NaturalSpecimen` and adds an optional scientific name and geological
  age.

  CRM defines E20 as items that live, have lived, or are natural products of or from
  living

  organisms, which covers fossils and preserved animal remains. Mineral and other
  non-biological

  geological specimens are not E20: use the generic `HeritageObject` base for those.

  '
allOf:
- $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-object/schema.yaml
- type: object
  required:
  - type
  properties:
    type:
      const: NaturalSpecimen
      description: Fixed type token (maps to crm:E20_Biological_Object).
    scientificName:
      type: string
      description: Scientific (Latin) name of the taxon, at whatever rank is known
        (e.g. "Ammonoidea", "Cervus elaphus"). Maps to dwc:scientificName.
      x-jsonld-id: http://rs.tdwg.org/dwc/terms/scientificName
    geologicalAge:
      type: string
      description: Geological age or period of a fossil specimen, free text or a chronostratigraphic
        term (e.g. "Upper Jurassic", "150-160 Ma"). Maps to dct:temporal.
      x-jsonld-id: http://purl.org/dc/terms/temporal
x-jsonld-prefixes:
  dwc: http://rs.tdwg.org/dwc/terms/
  dct: http://purl.org/dc/terms/
x-bblocks-metadata:
  itemIdentifier: ogc.heritage.natural-specimen
  register: https://ogcincubator.github.io/bblocks-heritage/build/register.json
  version: '0.1'
  dateOfLastChange: '2026-12-09'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/natural-specimen/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/natural-specimen/schema.yaml)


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
    "scientificName": "dwc:scientificName",
    "geologicalAge": "dct:temporal",
    "crm": "http://www.cidoc-crm.org/cidoc-crm/",
    "rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#",
    "dct": "http://purl.org/dc/terms/",
    "prov": "http://www.w3.org/ns/prov#",
    "hdto": "http://isl.ics.forth.gr/ontology/echoes/",
    "dwc": "http://rs.tdwg.org/dwc/terms/",
    "@version": 1.1
  }
}
```

You can find the full JSON-LD context here:
[context.jsonld](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/natural-specimen/context.jsonld)

## Sources

* [CIDOC-CRM E20 Biological Object](https://cidoc-crm.org/html/cidoc_crm_v7.1.3.html#E20)
* [Darwin Core scientificName](https://dwc.tdwg.org/terms/#dwc:scientificName)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-heritage](https://github.com/ogcincubator/bblocks-heritage)
* Path: `_sources/natural-specimen`

