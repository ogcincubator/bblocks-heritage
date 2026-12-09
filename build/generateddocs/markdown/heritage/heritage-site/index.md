
# Heritage Site (Schema)

`ogc.heritage.heritage-site` *v0.5*

A designated heritage site or pilot area, typed as CIDOC-CRM E27 Site. Extends 'place' with site-level designation, responsible organisation and rights fields.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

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

## Examples

### Reggia di Venaria Reale pilot site (REQ-001)
The Reggia di Venaria pilot area as a heritage site: UNESCO World Heritage designation, responsible consortium, CC-BY rights, boundary polygon, and Getty TGN authority match. Covers REQ-001 (Venaria overall pilot area).
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/site/reggia-di-venaria",
  "type": "Feature",
  "geometry": {
    "type": "Polygon",
    "coordinates": [
      [
        [
          7.617,
          45.13
        ],
        [
          7.642,
          45.13
        ],
        [
          7.642,
          45.145
        ],
        [
          7.617,
          45.145
        ],
        [
          7.617,
          45.13
        ]
      ]
    ]
  },
  "properties": {
    "identifier": "RV-SITE-001",
    "name": "Reggia di Venaria Reale",
    "siteType": "http://vocab.getty.edu/aat/300006915",
    "designation": [
      {
        "reference": "World Heritage List no. 823",
        "authority": "UNESCO"
      }
    ],
    "responsibleOrganisation": "Consorzio delle Residenze Reali Sabaude",
    "rights": "https://creativecommons.org/licenses/by/4.0/",
    "sameAs": "http://vocab.getty.edu/tgn/7011057",
    "crmType": "crm:E27_Site",
    "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
  }
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-site/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/site/reggia-di-venaria",
  "type": "Feature",
  "geometry": {
    "type": "Polygon",
    "coordinates": [
      [
        [
          7.617,
          45.13
        ],
        [
          7.642,
          45.13
        ],
        [
          7.642,
          45.145
        ],
        [
          7.617,
          45.145
        ],
        [
          7.617,
          45.13
        ]
      ]
    ]
  },
  "properties": {
    "identifier": "RV-SITE-001",
    "name": "Reggia di Venaria Reale",
    "siteType": "http://vocab.getty.edu/aat/300006915",
    "designation": [
      {
        "reference": "World Heritage List no. 823",
        "authority": "UNESCO"
      }
    ],
    "responsibleOrganisation": "Consorzio delle Residenze Reali Sabaude",
    "rights": "https://creativecommons.org/licenses/by/4.0/",
    "sameAs": "http://vocab.getty.edu/tgn/7011057",
    "crmType": "crm:E27_Site",
    "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
  }
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix dct: <http://purl.org/dc/terms/> .
@prefix geojson: <https://purl.org/geojson/vocab#> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .
@prefix owl: <http://www.w3.org/2002/07/owl#> .
@prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

<https://heritalise-eccch.eu/resource/site/reggia-di-venaria> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E27_Site,
        geojson:Feature ;
    rdfs:label "Reggia di Venaria Reale" ;
    dct:rights "https://creativecommons.org/licenses/by/4.0/" ;
    crm:P1_is_identified_by [ dct:publisher "UNESCO" ;
            crm:P190_has_symbolic_content "World Heritage List no. 823" ],
        "RV-SITE-001" ;
    crm:P2_has_type <http://vocab.getty.edu/aat/300006915> ;
    crm:P50_has_current_keeper "Consorzio delle Residenze Reali Sabaude" ;
    owl:sameAs <http://vocab.getty.edu/tgn/7011057> ;
    geojson:geometry [ a geojson:Polygon ;
            geojson:coordinates ( ( ( 7.617e+00 4.513e+01 ) ( 7.642e+00 4.513e+01 ) ( 7.642e+00 4.5145e+01 ) ( 7.617e+00 4.5145e+01 ) ( 7.617e+00 4.513e+01 ) ) ) ] .


```


### Villa Portelli garden as a heritage site (MT-03)
The Villa Portelli garden (Malta pilot) as a heritage site: national monument designation, Heritage Malta as responsible organisation, boundary polygon. Demonstrates reuse of the same block for a different pilot's garden-level entity (MT-03), distinguished only by siteType and designation values.
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/site/villa-portelli-garden",
  "type": "Feature",
  "geometry": {
    "type": "Polygon",
    "coordinates": [
      [
        [
          14.512,
          35.895
        ],
        [
          14.516,
          35.895
        ],
        [
          14.516,
          35.898
        ],
        [
          14.512,
          35.898
        ],
        [
          14.512,
          35.895
        ]
      ]
    ]
  },
  "properties": {
    "identifier": "MT-SITE-GARDEN-01",
    "name": "Villa Portelli Garden",
    "siteType": "http://vocab.getty.edu/aat/300008012",
    "designation": [
      {
        "reference": "Grade 1 Scheduled Monument",
        "authority": "Superintendence of Cultural Heritage, Malta"
      }
    ],
    "responsibleOrganisation": "Heritage Malta",
    "rights": "https://creativecommons.org/licenses/by-nc/4.0/",
    "crmType": "crm:E27_Site",
    "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
  }
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-site/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/site/villa-portelli-garden",
  "type": "Feature",
  "geometry": {
    "type": "Polygon",
    "coordinates": [
      [
        [
          14.512,
          35.895
        ],
        [
          14.516,
          35.895
        ],
        [
          14.516,
          35.898
        ],
        [
          14.512,
          35.898
        ],
        [
          14.512,
          35.895
        ]
      ]
    ]
  },
  "properties": {
    "identifier": "MT-SITE-GARDEN-01",
    "name": "Villa Portelli Garden",
    "siteType": "http://vocab.getty.edu/aat/300008012",
    "designation": [
      {
        "reference": "Grade 1 Scheduled Monument",
        "authority": "Superintendence of Cultural Heritage, Malta"
      }
    ],
    "responsibleOrganisation": "Heritage Malta",
    "rights": "https://creativecommons.org/licenses/by-nc/4.0/",
    "crmType": "crm:E27_Site",
    "hdtoType": "hdto:HC3_Tangible_Heritage_Entity"
  }
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix dct: <http://purl.org/dc/terms/> .
@prefix geojson: <https://purl.org/geojson/vocab#> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .
@prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

<https://heritalise-eccch.eu/resource/site/villa-portelli-garden> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E27_Site,
        geojson:Feature ;
    rdfs:label "Villa Portelli Garden" ;
    dct:rights "https://creativecommons.org/licenses/by-nc/4.0/" ;
    crm:P1_is_identified_by [ dct:publisher "Superintendence of Cultural Heritage, Malta" ;
            crm:P190_has_symbolic_content "Grade 1 Scheduled Monument" ],
        "MT-SITE-GARDEN-01" ;
    crm:P2_has_type <http://vocab.getty.edu/aat/300008012> ;
    crm:P50_has_current_keeper "Heritage Malta" ;
    geojson:geometry [ a geojson:Polygon ;
            geojson:coordinates ( ( ( 1.4512e+01 3.5895e+01 ) ( 1.4516e+01 3.5895e+01 ) ( 1.4516e+01 3.5898e+01 ) ( 1.4512e+01 3.5898e+01 ) ( 1.4512e+01 3.5895e+01 ) ) ) ] .


```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: Heritage Site
description: 'A designated cultural heritage site or pilot study area, typed as CIDOC-CRM
  E27 Site

  (a subclass of E26 Physical Feature). Profiles ogc.heritage.place,

  inheriting JSON-FG geometry and core CIDOC-CRM place attributes, and adding site-level

  designation, responsible organisation and rights fields.


  A garden, palace complex or protected landscape is modelled as a heritage-site with
  an

  appropriate siteType; sub-zones within the site are modelled as ogc.heritage.place
  records

  linked back via partOf.

  '
allOf:
- $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/place/schema.yaml
- type: object
  properties:
    properties:
      type: object
      properties:
        siteType:
          type: string
          format: uri
          description: 'Heritage designation type as a controlled vocabulary URI (typically
            Getty AAT). Examples: palace complex, garden, World Heritage Site, national
            monument. Maps to crm:P2_has_type.'
          x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P2_has_type
          x-jsonld-type: '@id'
        designation:
          type: array
          description: 'Formal heritage designations of the site (a site can have
            several: a listing, a scheduling, a World Heritage inscription). Each
            entry maps to a crm:P1_is_identified_by identifier node.'
          items:
            type: object
            required:
            - reference
            properties:
              reference:
                type: string
                description: The designation's reference or label, e.g. "LB31781",
                  "SM1870", "World Heritage List no. 823" (crm:P190_has_symbolic_content).
                x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P190_has_symbolic_content
              authority:
                type: string
                description: Body that made the designation, e.g. "Historic Environment
                  Scotland", "UNESCO" (dct:publisher).
                x-jsonld-id: http://purl.org/dc/terms/publisher
              category:
                type: string
                description: Designation category or grade, e.g. "Category B", "Grade
                  1" (dct:type).
                x-jsonld-id: http://purl.org/dc/terms/type
              uri:
                type: string
                format: uri
                description: URI of the designation record, e.g. a trove.scot or HES
                  page (@id).
                x-jsonld-id: '@id'
          x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P1_is_identified_by
          x-jsonld-container: '@set'
        theme:
          type: array
          description: Themes the site is associated with (e.g. climate change, decolonization,
            a Sustainable Development Goal, a threat), as SKOS concept URIs. Maps
            to dct:subject.
          items:
            type: string
            format: uri
          x-jsonld-id: http://purl.org/dc/terms/subject
          x-jsonld-type: '@id'
          x-jsonld-container: '@set'
        responsibleOrganisation:
          type: string
          description: Name or URI of the body responsible for managing or custodying
            this site (crm:P50_has_current_keeper).
          x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P50_has_current_keeper
        rights:
          type: string
          description: Access and use rights statement, preferably a Creative Commons
            or rights statement URI (dct:rights).
          x-jsonld-id: http://purl.org/dc/terms/rights
        crmType:
          type: string
          const: crm:E27_Site
          description: Fixed CIDOC-CRM class (E27 Site). Maps via context directly
            to rdf:type, because the JSON-FG envelope fixes `type` to the literal
            "Feature" and so emits no CRM class of its own. Gives SHACL shapes a class
            to target.
          x-jsonld-id: http://www.w3.org/1999/02/22-rdf-syntax-ns#type
          x-jsonld-type: '@id'
        hdtoType:
          type: string
          const: hdto:HC3_Tangible_Heritage_Entity
          description: Fixed HDTO co-type (ECCCH Heritage Digital Twin Ontology, D7.1).
            Maps via context directly to rdf:type. Required so every instance is HDTO-typed
            on a plain JSON-LD parse, without a post-processing step.
          x-jsonld-id: http://www.w3.org/1999/02/22-rdf-syntax-ns#type
          x-jsonld-type: '@id'
      required:
      - siteType
      - crmType
      - hdtoType
x-jsonld-prefixes:
  rdf: http://www.w3.org/1999/02/22-rdf-syntax-ns#
  crm: http://www.cidoc-crm.org/cidoc-crm/
  dct: http://purl.org/dc/terms/
  hdto: http://isl.ics.forth.gr/ontology/echoes/
x-bblocks-metadata:
  itemIdentifier: ogc.heritage.heritage-site
  register: https://ogcincubator.github.io/bblocks-heritage/build/register.json
  version: '0.5'
  dateOfLastChange: '2026-12-09'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-site/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-site/schema.yaml)


# JSON-LD Context

```jsonld
{
  "@context": {
    "Feature": "geojson:Feature",
    "FeatureCollection": "geojson:FeatureCollection",
    "GeometryCollection": "geojson:GeometryCollection",
    "LineString": "geojson:LineString",
    "MultiLineString": "geojson:MultiLineString",
    "MultiPoint": "geojson:MultiPoint",
    "MultiPolygon": "geojson:MultiPolygon",
    "Point": "geojson:Point",
    "Polygon": "geojson:Polygon",
    "features": {
      "@container": "@set",
      "@id": "geojson:features"
    },
    "type": "@type",
    "id": "@id",
    "properties": "@nest",
    "geometry": "geojson:geometry",
    "bbox": {
      "@container": "@list",
      "@id": "geojson:bbox"
    },
    "links": {
      "@context": {
        "href": {
          "@type": "@id",
          "@id": "oa:hasTarget"
        },
        "rel": {
          "@context": {
            "@base": "http://www.iana.org/assignments/relation/"
          },
          "@id": "http://www.iana.org/assignments/relation",
          "@type": "@id"
        },
        "type": "dct:type",
        "hreflang": "dct:language",
        "title": "rdfs:label",
        "length": "dct:extent"
      },
      "@id": "rdfs:seeAlso"
    },
    "featureType": "@type",
    "time": {
      "@context": {
        "date": {
          "@id": "owlTime:hasTime",
          "@type": "xsd:date"
        },
        "timestamp": {
          "@id": "owlTime:hasTime",
          "@type": "xsd:dateTime"
        },
        "interval": {
          "@id": "owlTime:hasTime",
          "@container": "@list"
        }
      },
      "@id": "dct:time"
    },
    "coordRefSys": "http://www.opengis.net/def/glossary/term/CoordinateReferenceSystemCRS",
    "place": "dct:spatial",
    "Polyhedron": "geojson:Polyhedron",
    "MultiPolyhedron": "geojson:MultiPolyhedron",
    "Prism": {
      "@id": "geojson:Prism",
      "@context": {
        "base": "geojson:prismBase",
        "lower": "geojson:prismLower",
        "upper": "geojson:prismUpper"
      }
    },
    "MultiPrism": {
      "@id": "geojson:MultiPrism",
      "@context": {
        "prisms": "geojson:prisms"
      }
    },
    "coordinates": {
      "@container": "@list",
      "@id": "geojson:coordinates"
    },
    "geometries": {
      "@id": "geojson:geometry",
      "@container": "@list"
    },
    "siteType": {
      "@id": "crm:P2_has_type",
      "@type": "@id"
    },
    "designation": {
      "@context": {
        "reference": "crm:P190_has_symbolic_content",
        "authority": "dct:publisher",
        "category": "dct:type",
        "uri": "@id"
      },
      "@id": "crm:P1_is_identified_by",
      "@container": "@set"
    },
    "theme": {
      "@id": "dct:subject",
      "@type": "@id",
      "@container": "@set"
    },
    "responsibleOrganisation": "crm:P50_has_current_keeper",
    "rights": "dct:rights",
    "crmType": {
      "@id": "rdf:type",
      "@type": "@id"
    },
    "hdtoType": {
      "@id": "rdf:type",
      "@type": "@id"
    },
    "geojson": "https://purl.org/geojson/vocab#",
    "rdfs": "http://www.w3.org/2000/01/rdf-schema#",
    "oa": "http://www.w3.org/ns/oa#",
    "dct": "http://purl.org/dc/terms/",
    "owlTime": "http://www.w3.org/2006/time#",
    "xsd": "http://www.w3.org/2001/XMLSchema#",
    "crm": "http://www.cidoc-crm.org/cidoc-crm/",
    "owl": "http://www.w3.org/2002/07/owl#",
    "rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#",
    "hdto": "http://isl.ics.forth.gr/ontology/echoes/",
    "identifier": "crm:P1_is_identified_by",
    "name": "rdfs:label",
    "placeType": {
      "@id": "crm:P2_has_type",
      "@type": "@id"
    },
    "partOf": {
      "@id": "crm:P89_falls_within",
      "@type": "@id"
    },
    "sameAs": {
      "@id": "owl:sameAs",
      "@type": "@id"
    },
    "@version": 1.1
  }
}
```

You can find the full JSON-LD context here:
[context.jsonld](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/heritage-site/context.jsonld)

## Sources

* [CIDOC-CRM E27 Site](https://cidoc-crm.org/html/cidoc_crm_v7.1.3.html#E27)
* [ECHOES D7.1 "The Digital Commons" v1.0 (HDTO)](https://zenodo.org/records/20445938)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-heritage](https://github.com/ogcincubator/bblocks-heritage)
* Path: `_sources/heritage-site`

