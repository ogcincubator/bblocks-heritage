
# Source Carrier (Schema)

`ogc.heritage.source-carrier` *v0.4*

A physical original document, photograph, drawing, negative or bound volume that carries heritage information, modelled as CIDOC-CRM E31 Document. Records the physical carrier from which digital surrogates are derived, with repository, archival code, and rights metadata.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

# Source Carrier

A physical original document, photograph, drawing, negative or bound volume that carries heritage
information, modelled as **CIDOC-CRM E31 Document**. This block records the *physical carrier* —
the original artefact held in an archive, library or collection — as distinct from any digital
copy derived from it.

The intended workflow is:
1. A `source-carrier` record describes the physical original.
2. An [`ogc.heritage.digital-surrogate`](../digital-surrogate/) record describes the digital copy
   and includes a mandatory `prov:wasDerivedFrom` link back to this source carrier.
3. An [`ogc.heritage.historical-statement`](../historical-statement/) can reference this carrier
   as its `sourceRecord` when extracting historical knowledge.

## CRM anchor

| Class | Role |
|-------|------|
| `crm:E31_Document` | The physical carrier as both a physical object and an information-bearing entity |

The JSON `type: "SourceCarrier"` token maps to `crm:E31_Document` via the JSON-LD context.

## Properties

| Property | JSON key | CRM / DCT mapping | Required |
|----------|----------|--------------------|----------|
| Type token | `type` | `@type` → `crm:E31_Document` | yes |
| Carrier type | `carrierType` | `crm:P2_has_type` (Getty AAT URI) | no |
| Title | `title` | `crm:P102_has_title` | yes |
| Creator(s) | `creator` | `dct:creator` | no |
| Date / period | `datePeriod` | `crm:P4_has_time-span` | no |
| Language | `language` | `dct:language` (BCP 47) | no |
| Repository | `repository` | `crm:P50_has_current_keeper` | no |
| Archival code | `archivalCode` | `crm:P1_is_identified_by` | no |
| Collection / series | `collection` | `dct:isPartOf` | no |
| Physical format | `physicalFormat` | `crm:P3_has_note` | no |
| Condition | `condition` | `crm:P44_has_condition` | no |
| Rights | `rights` | `dct:rights` | no |
| Documents object | `documentsObject` | `crm:P70_documents` | no |

## Design notes

- **E31 Document is immaterial** — In CIDOC-CRM 7.1.3, E31 Document is a subclass of E73
  Information Object only: it is the propositional content, not the physical item. This block
  also records physical attributes (format, condition, repository), whose CRM domains
  (E18 Physical Thing, via `P44` and `P50`) E31 does not have. The carrier is therefore co-typed
  E22 Human-Made Object (`crmType`) as well as E31, the pragmatic stand-in for CRM's own pattern
  of a physical object that `P128 carries` a document.
- **`carrierType` as Getty AAT URI** — Use Getty AAT to distinguish carrier subtypes rather than a
  free text `subtype` field. Example URIs: manuscript (300265483), photograph (300046300),
  architectural drawing (300034787), photographic negative (300127173), bound volume (300028051).
- **`repository` as label or URI** — When the holding institution has a stable URI (ISNI, VIAF,
  Wikidata), prefer that. Literals are accepted for institutions without one.
- **`documentsObject` is optional** — The link from carrier to its heritage subject is provided
  where known, but archives often lack this attribution in their finding aids. The reverse direction
  (heritage object documented by this carrier) can also be expressed via the heritage object's own
  `prov:wasInfluencedBy` or through the `historical-statement` block.
- **Digital surrogates link back** — The forward link from source carrier to digital surrogate is
  not modelled here (to avoid circular dependency in the authoring order). The `digital-surrogate`
  block carries a mandatory `prov:wasDerivedFrom` pointing to the source carrier URI.

## Use cases

- **Venaria REQ-012** — Physical originals (drawings, plans, manuscripts) held in the Archivio di
  Stato di Torino and other repositories, from which digital surrogates were produced.
- **Malta MT-05** — Historical photographs of Villa Portelli (glass plates, prints) held in the
  Malta National Archives or private collections.
- **Malta MT-06** — Books, ledgers and archival documents from the villa's estate records.

## Examples

### Venaria — 18th-century architectural plan from the State Archive of Turin
An 18th-century architectural plan of the Reggia di Venaria's piano nobile, held at the State Archive of Turin, with archival reference, creator, rights and a link to the building it documents.
#### json
```json
{
  "type": "SourceCarrier",
  "id": "https://heritalise-eccch.eu/resource/carrier/asto-venaria-mazzo12-n3",
  "crmType": "crm:E22_Human-Made_Object",
  "carrierType": "http://vocab.getty.edu/aat/300034787",
  "title": "Pianta del piano nobile della Reggia di Venaria — Juvarra, c. 1716",
  "creator": [
    "http://vocab.getty.edu/ulan/500115568"
  ],
  "datePeriod": "c. 1716",
  "language": "it",
  "repository": "Archivio di Stato di Torino",
  "archivalCode": "ASTo, Corte, Venaria Reale, mazzo 12, n. 3",
  "collection": "Corte — Venaria Reale",
  "physicalFormat": "58 × 82 cm, ink and wash on paper, rolled",
  "condition": "good — minor foxing on margins",
  "rights": "http://rightsstatements.org/vocab/InC-EDU/1.0/",
  "documentsObject": "https://heritalise-eccch.eu/resource/building/galleria-grande"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/source-carrier/context.jsonld",
  "type": "SourceCarrier",
  "id": "https://heritalise-eccch.eu/resource/carrier/asto-venaria-mazzo12-n3",
  "crmType": "crm:E22_Human-Made_Object",
  "carrierType": "http://vocab.getty.edu/aat/300034787",
  "title": "Pianta del piano nobile della Reggia di Venaria \u2014 Juvarra, c. 1716",
  "creator": [
    "http://vocab.getty.edu/ulan/500115568"
  ],
  "datePeriod": "c. 1716",
  "language": "it",
  "repository": "Archivio di Stato di Torino",
  "archivalCode": "ASTo, Corte, Venaria Reale, mazzo 12, n. 3",
  "collection": "Corte \u2014 Venaria Reale",
  "physicalFormat": "58 \u00d7 82 cm, ink and wash on paper, rolled",
  "condition": "good \u2014 minor foxing on margins",
  "rights": "http://rightsstatements.org/vocab/InC-EDU/1.0/",
  "documentsObject": "https://heritalise-eccch.eu/resource/building/galleria-grande"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix dct: <http://purl.org/dc/terms/> .

<https://heritalise-eccch.eu/resource/carrier/asto-venaria-mazzo12-n3> a crm:E22_Human-Made_Object,
        crm:E31_Document ;
    dct:creator <http://vocab.getty.edu/ulan/500115568> ;
    dct:isPartOf "Corte — Venaria Reale" ;
    dct:language "it" ;
    dct:rights "http://rightsstatements.org/vocab/InC-EDU/1.0/" ;
    crm:P102_has_title "Pianta del piano nobile della Reggia di Venaria — Juvarra, c. 1716" ;
    crm:P1_is_identified_by "ASTo, Corte, Venaria Reale, mazzo 12, n. 3" ;
    crm:P2_has_type <http://vocab.getty.edu/aat/300034787> ;
    crm:P3_has_note "58 × 82 cm, ink and wash on paper, rolled" ;
    crm:P44_has_condition "good — minor foxing on margins" ;
    crm:P4_has_time-span "c. 1716" ;
    crm:P50_has_current_keeper "Archivio di Stato di Torino" ;
    crm:P70_documents <https://heritalise-eccch.eu/resource/building/galleria-grande> .


```


### Malta — historic photograph of Villa Portelli main facade (c. 1920)
A c. 1920 photograph of the Villa Portelli main facade, held at the Malta National Archives, with archival reference, physical condition and a link to the building it documents.
#### json
```json
{
  "type": "SourceCarrier",
  "id": "https://heritalise-eccch.eu/resource/carrier/mna-portelli-photo-1920-042",
  "crmType": "crm:E22_Human-Made_Object",
  "carrierType": "http://vocab.getty.edu/aat/300046300",
  "title": "Villa Portelli main facade — exterior view, c. 1920",
  "datePeriod": "c. 1920",
  "repository": "Malta National Archives",
  "archivalCode": "MNA/PHO/1920/042",
  "collection": "Maltese Heritage Photography Collection",
  "physicalFormat": "13 × 18 cm silver gelatin print",
  "condition": "fair — surface scratches, slight yellowing",
  "rights": "http://rightsstatements.org/vocab/NoC-NC/1.0/",
  "documentsObject": "https://heritalise-eccch.eu/resource/building/villa-portelli-main"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/source-carrier/context.jsonld",
  "type": "SourceCarrier",
  "id": "https://heritalise-eccch.eu/resource/carrier/mna-portelli-photo-1920-042",
  "crmType": "crm:E22_Human-Made_Object",
  "carrierType": "http://vocab.getty.edu/aat/300046300",
  "title": "Villa Portelli main facade \u2014 exterior view, c. 1920",
  "datePeriod": "c. 1920",
  "repository": "Malta National Archives",
  "archivalCode": "MNA/PHO/1920/042",
  "collection": "Maltese Heritage Photography Collection",
  "physicalFormat": "13 \u00d7 18 cm silver gelatin print",
  "condition": "fair \u2014 surface scratches, slight yellowing",
  "rights": "http://rightsstatements.org/vocab/NoC-NC/1.0/",
  "documentsObject": "https://heritalise-eccch.eu/resource/building/villa-portelli-main"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix dct: <http://purl.org/dc/terms/> .

<https://heritalise-eccch.eu/resource/carrier/mna-portelli-photo-1920-042> a crm:E22_Human-Made_Object,
        crm:E31_Document ;
    dct:isPartOf "Maltese Heritage Photography Collection" ;
    dct:rights "http://rightsstatements.org/vocab/NoC-NC/1.0/" ;
    crm:P102_has_title "Villa Portelli main facade — exterior view, c. 1920" ;
    crm:P1_is_identified_by "MNA/PHO/1920/042" ;
    crm:P2_has_type <http://vocab.getty.edu/aat/300046300> ;
    crm:P3_has_note "13 × 18 cm silver gelatin print" ;
    crm:P44_has_condition "fair — surface scratches, slight yellowing" ;
    crm:P4_has_time-span "c. 1920" ;
    crm:P50_has_current_keeper "Malta National Archives" ;
    crm:P70_documents <https://heritalise-eccch.eu/resource/building/villa-portelli-main> .


```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: Source Carrier
description: "A physical original document, photograph, drawing, negative or bound
  volume that carries heritage information (CIDOC-CRM E31 Document). Records the physical
  carrier \u2014 the entity from which digital surrogates (ogc.heritage.digital-surrogate)
  are derived \u2014 including repository location, archival reference, rights and
  physical condition."
type: object
required:
- id
- type
- crmType
- title
properties:
  crmType:
    const: crm:E22_Human-Made_Object
    description: Fixed CIDOC-CRM co-type (E22 Human-Made Object), mapped to rdf:type.
      The carrier is a physical item as well as a document (E31), and the physical
      properties here (condition, keeper) need a physical class in CRM 7.1.3, where
      E31 is immaterial.
    x-jsonld-id: http://www.w3.org/1999/02/22-rdf-syntax-ns#type
    x-jsonld-type: '@id'
  id:
    type: string
    format: uri
    description: Persistent URI identifying this source carrier record.
    x-jsonld-id: '@id'
  type:
    const: SourceCarrier
    description: Fixed type token identifying this record as a source carrier (maps
      to crm:E31_Document).
    x-jsonld-id: '@type'
  carrierType:
    type: string
    format: uri
    description: 'Getty AAT URI for the physical carrier type, e.g.: paper document
      (300264612), photograph (300046300), architectural drawing (300034787), photographic
      negative (300127173), bound volume (300028051).'
    x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P2_has_type
    x-jsonld-type: '@id'
  title:
    type: string
    description: Title or descriptive label of the physical carrier (crm:P102_has_title).
    x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P102_has_title
  creator:
    oneOf:
    - type: string
      format: uri
    - type: array
      items:
        type: string
        format: uri
    description: URI(s) of the person(s) or organisation(s) who created the carrier
      (dct:creator).
    x-jsonld-id: http://purl.org/dc/terms/creator
    x-jsonld-type: '@id'
  datePeriod:
    type: string
    description: "Date or date range of creation (free text or ISO 8601, e.g. \"1742\",
      \"1890\u20131910\")."
    x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P4_has_time-span
  language:
    type: string
    description: BCP 47 language code of the textual content, if applicable (e.g.
      "it", "en", "mt").
    x-jsonld-id: http://purl.org/dc/terms/language
  repository:
    type: string
    description: Name or URI of the institution holding the physical carrier (crm:P50_has_current_keeper).
      Use a URI where available (e.g. ISNI, Wikidata).
    x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P50_has_current_keeper
  archivalCode:
    type: string
    description: Archival reference code, call number or shelfmark assigned by the
      holding institution (crm:P1_is_identified_by), e.g. "ASTo, Corte, Venaria Reale,
      mazzo 12, n. 3".
    x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P1_is_identified_by
  collection:
    type: string
    description: Collection or archival series to which this carrier belongs (dct:isPartOf).
    x-jsonld-id: http://purl.org/dc/terms/isPartOf
  physicalFormat:
    type: string
    description: "Physical dimensions, substrate and format description, e.g. \"44
      \xD7 62 cm, ink on paper, rolled\"."
    x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P3_has_note
  condition:
    type: string
    description: "Overall physical condition of the carrier, e.g. \"good\", \"fragile
      \u2014 foxing on margins\", \"damaged \u2014 lower third missing\" (crm:P44_has_condition)."
    x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P44_has_condition
  rights:
    type: string
    description: "Access rights or licence URI or label, e.g. a Creative Commons URI
      or \"Restricted \u2014 archive access only\" (dct:rights)."
    x-jsonld-id: http://purl.org/dc/terms/rights
  documentsObject:
    type: string
    format: uri
    description: "URI of the heritage-object, place or site that this carrier documents
      (crm:P70_documents). Optional \u2014 use when the primary subject is known."
    x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P70_documents
    x-jsonld-type: '@id'
x-jsonld-extra-terms:
  SourceCarrier: http://www.cidoc-crm.org/cidoc-crm/E31_Document
x-jsonld-prefixes:
  crm: http://www.cidoc-crm.org/cidoc-crm/
  dct: http://purl.org/dc/terms/
  rdf: http://www.w3.org/1999/02/22-rdf-syntax-ns#
x-bblocks-metadata:
  itemIdentifier: ogc.heritage.source-carrier
  register: https://ogcincubator.github.io/bblocks-heritage/build/register.json
  version: '0.4'
  dateOfLastChange: '2026-12-09'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/source-carrier/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/source-carrier/schema.yaml)


# JSON-LD Context

```jsonld
{
  "@context": {
    "SourceCarrier": "crm:E31_Document",
    "crmType": {
      "@id": "rdf:type",
      "@type": "@id"
    },
    "id": "@id",
    "type": "@type",
    "carrierType": {
      "@id": "crm:P2_has_type",
      "@type": "@id"
    },
    "title": "crm:P102_has_title",
    "creator": {
      "@id": "dct:creator",
      "@type": "@id"
    },
    "datePeriod": "crm:P4_has_time-span",
    "language": "dct:language",
    "repository": "crm:P50_has_current_keeper",
    "archivalCode": "crm:P1_is_identified_by",
    "collection": "dct:isPartOf",
    "physicalFormat": "crm:P3_has_note",
    "condition": "crm:P44_has_condition",
    "rights": "dct:rights",
    "documentsObject": {
      "@id": "crm:P70_documents",
      "@type": "@id"
    },
    "crm": "http://www.cidoc-crm.org/cidoc-crm/",
    "dct": "http://purl.org/dc/terms/",
    "rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#",
    "@version": 1.1
  }
}
```

You can find the full JSON-LD context here:
[context.jsonld](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/source-carrier/context.jsonld)

## Sources

* [CIDOC-CRM E31 Document](https://cidoc-crm.org/html/cidoc_crm_v7.1.3.html#E31)
* [ISAD(G) General International Standard Archival Description](https://www.ica.org/sites/default/files/CBPS_2000_Guidelines_ISAD%28G%29_Second-edition_EN.pdf)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-heritage](https://github.com/ogcincubator/bblocks-heritage)
* Path: `_sources/source-carrier`

