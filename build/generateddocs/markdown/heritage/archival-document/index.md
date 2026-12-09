
# Heritage Archival Document (Schema)

`ogc.heritage.archival-document` *v0.4*

A digital-representation profile constrained to archival document formats (PDF/A, LIDO/XML), with a mandatory persistent identifier for long-term archival reference.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

## Heritage Archival Document

An `ArchivalDocument` is a [`digital-representation`](../digital-representation) constrained to
archival document formats — PDF/A or LIDO/XML — covering D8.2 profile C (long-term archival and
metadata-exchange records).

Unlike the other digital-representation profiles, `persistentIdentifier` is **mandatory** here:
archival records are expected to be citable and durably resolvable, which is the whole point of
migrating a legacy paper or filesystem archive into this model (UC-V-3).

## HDTO alignment

`hdtoType` (required, inherited from `digital-representation`) is pinned to a fixed `const` of
`hdto:HC5_Digital_Representation` — a digitised archival document has no more specific HC5-family
class in D7.1. `crmdigType` (`crmdig:D9_Data_Object`) is also inherited and required. Both are
asserted via context on a plain JSON-LD parse. See
[`digital-representation`](../digital-representation)'s description for the full HC5 rationale.

## Examples

### A LIDO/XML catalogue record with a Handle PID
A LIDO/XML export of the fishing creel's catalogue record, migrated from a legacy archive (UC-V-3) and minted with a persistent Handle.
#### json
```json
{
  "provType": "Entity",
  "id": "https://heritalise-eccch.eu/resource/digital/fishing-creel-lido-record",
  "crmType": "crm:E31_Document",
  "identifier": "WHM-1923.45-LIDO",
  "isAbout": "https://heritalise-eccch.eu/resource/object/fishing-creel",
  "mediaType": "text/xml",
  "persistentIdentifier": "https://hdl.handle.net/10.1234/whm-1923.45",
  "crmdigType": "crmdig:D9_Data_Object",
  "hdtoType": "hdto:HC5_Digital_Representation"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/archival-document/context.jsonld",
  "provType": "Entity",
  "id": "https://heritalise-eccch.eu/resource/digital/fishing-creel-lido-record",
  "crmType": "crm:E31_Document",
  "identifier": "WHM-1923.45-LIDO",
  "isAbout": "https://heritalise-eccch.eu/resource/object/fishing-creel",
  "mediaType": "text/xml",
  "persistentIdentifier": "https://hdl.handle.net/10.1234/whm-1923.45",
  "crmdigType": "crmdig:D9_Data_Object",
  "hdtoType": "hdto:HC5_Digital_Representation"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix crmdig: <http://www.cidoc-crm.org/extensions/crmdig/> .
@prefix dct: <http://purl.org/dc/terms/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .
@prefix prov: <http://www.w3.org/ns/prov#> .

<https://heritalise-eccch.eu/resource/digital/fishing-creel-lido-record> a hdto:HC5_Digital_Representation,
        crm:E31_Document,
        crmdig:D9_Data_Object,
        prov:Entity ;
    dct:format "text/xml" ;
    crm:P129_is_about <https://heritalise-eccch.eu/resource/object/fishing-creel> ;
    crm:P1_is_identified_by "WHM-1923.45-LIDO",
        "https://hdl.handle.net/10.1234/whm-1923.45" .


```


### CAD/DWG architectural plan from Malta (HM-08)
A ground floor plan of Villa Portelli, held as an AutoCAD DWG file (`application/dwg`), minted with a Handle persistent identifier and accessible via a download URL. Attributed to the Heritage Malta conservation department. Covers HM-08 (CAD/DWG architectural drawings of heritage buildings).
#### json
```json
{
  "provType": "Entity",
  "id": "https://heritalise-eccch.eu/resource/digital/villa-portelli-ground-floor-plan",
  "crmType": "crm:E31_Document",
  "identifier": "MT-CAD-GFP-001",
  "isAbout": "https://heritalise-eccch.eu/resource/site/villa-portelli",
  "mediaType": "application/dwg",
  "persistentIdentifier": "https://hdl.handle.net/10.9999/mt-cad-gfp-001",
  "url": "https://heritalise-eccch.eu/resource/files/villa-portelli-ground-floor.dwg",
  "wasAttributedTo": [
    "https://heritalise-eccch.eu/resource/actor/heritage-malta-conservation"
  ],
  "crmdigType": "crmdig:D9_Data_Object",
  "hdtoType": "hdto:HC5_Digital_Representation"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/archival-document/context.jsonld",
  "provType": "Entity",
  "id": "https://heritalise-eccch.eu/resource/digital/villa-portelli-ground-floor-plan",
  "crmType": "crm:E31_Document",
  "identifier": "MT-CAD-GFP-001",
  "isAbout": "https://heritalise-eccch.eu/resource/site/villa-portelli",
  "mediaType": "application/dwg",
  "persistentIdentifier": "https://hdl.handle.net/10.9999/mt-cad-gfp-001",
  "url": "https://heritalise-eccch.eu/resource/files/villa-portelli-ground-floor.dwg",
  "wasAttributedTo": [
    "https://heritalise-eccch.eu/resource/actor/heritage-malta-conservation"
  ],
  "crmdigType": "crmdig:D9_Data_Object",
  "hdtoType": "hdto:HC5_Digital_Representation"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix crmdig: <http://www.cidoc-crm.org/extensions/crmdig/> .
@prefix dcat: <http://www.w3.org/ns/dcat#> .
@prefix dct: <http://purl.org/dc/terms/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .
@prefix prov: <http://www.w3.org/ns/prov#> .

<https://heritalise-eccch.eu/resource/digital/villa-portelli-ground-floor-plan> a hdto:HC5_Digital_Representation,
        crm:E31_Document,
        crmdig:D9_Data_Object,
        prov:Entity ;
    dct:format "application/dwg" ;
    crm:P129_is_about <https://heritalise-eccch.eu/resource/site/villa-portelli> ;
    crm:P1_is_identified_by "MT-CAD-GFP-001",
        "https://hdl.handle.net/10.9999/mt-cad-gfp-001" ;
    dcat:accessURL <https://heritalise-eccch.eu/resource/files/villa-portelli-ground-floor.dwg> ;
    prov:wasAttributedTo <https://heritalise-eccch.eu/resource/actor/heritage-malta-conservation> .


```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: Heritage Archival Document
description: "A `digital-representation` constrained to archival document formats
  \u2014 PDF/A or LIDO/XML \u2014 with\na mandatory persistent identifier, for long-term
  archival reference (D8.2 profile C).\n"
allOf:
- $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/digital-representation/schema.yaml
- type: object
  required:
  - isAbout
  - mediaType
  - persistentIdentifier
  - crmType
  properties:
    crmType:
      const: crm:E31_Document
      description: Fixed CIDOC-CRM co-type (E31 Document), mapped to rdf:type. D7.1
        directs digital documents to E31 (HC5 documents are documents in the sense
        of E31).
      x-jsonld-id: http://www.w3.org/1999/02/22-rdf-syntax-ns#type
      x-jsonld-type: '@id'
    hdtoType:
      const: hdto:HC5_Digital_Representation
      description: "Pins the inherited hdtoType (from digital-representation, otherwise
        an enum of HC5/HC7/HC8) to plain HC5 \u2014 a digitised archival document
        has no more specific HC5-family class in D7.1."
    mediaType:
      type: string
      enum:
      - application/pdf
      - text/xml
      - application/dwg
      - image/vnd.dxf
      description: '`application/pdf` for a PDF/A document (ISO 19005), `text/xml`
        for a LIDO/XML record, `application/dwg` for an AutoCAD DWG architectural
        drawing, or `image/vnd.dxf` for a DXF drawing exchange file.'
x-jsonld-prefixes:
  rdf: http://www.w3.org/1999/02/22-rdf-syntax-ns#
  crm: http://www.cidoc-crm.org/cidoc-crm/
x-bblocks-metadata:
  itemIdentifier: ogc.heritage.archival-document
  register: https://ogcincubator.github.io/bblocks-heritage/build/register.json
  version: '0.4'
  dateOfLastChange: '2026-12-09'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/archival-document/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/archival-document/schema.yaml)


# JSON-LD Context

```jsonld
{
  "@context": {
    "wasInfluencedBy": {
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
      "@id": "prov:wasInfluencedBy",
      "@type": "@id"
    },
    "qualifiedInfluence": {
      "@context": {
        "influencer": {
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
          "@id": "prov:influencer",
          "@type": "@id"
        },
        "activity": {
          "@context": {
            "wasAssociatedWith": {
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
              "@id": "prov:wasAssociatedWith",
              "@type": "@id"
            }
          },
          "@id": "prov:activity",
          "@type": "@id"
        },
        "agent": {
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
          "@id": "prov:agent",
          "@type": "@id"
        }
      },
      "@id": "prov:qualifiedInfluence",
      "@type": "@id"
    },
    "hadMember": {
      "@id": "prov:hadMember",
      "@type": "@id"
    },
    "id": "@id",
    "provType": "@type",
    "entityType": {
      "@id": "prov:type",
      "@type": "@id"
    },
    "name": "rdfs:label",
    "wasGeneratedBy": {
      "@id": "prov:wasGeneratedBy",
      "@type": "@id"
    },
    "wasAttributedTo": {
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
      "@id": "prov:wasAttributedTo",
      "@type": "@id"
    },
    "wasDerivedFrom": {
      "@id": "prov:wasDerivedFrom",
      "@type": "@id"
    },
    "alternateOf": {
      "@id": "prov:alternateOf",
      "@type": "@id"
    },
    "hadPrimarySource": {
      "@id": "prov:hadPrimarySource",
      "@type": "@id"
    },
    "specializationOf": {
      "@id": "prov:specializationOf",
      "@type": "@id"
    },
    "wasInvalidatedBy": {
      "@id": "prov:wasInvalidatedBy",
      "@type": "@id"
    },
    "wasQuotedFrom": {
      "@id": "prov:wasQuotedFrom",
      "@type": "@id"
    },
    "wasRevisionOf": {
      "@id": "prov:wasRevisionOf",
      "@type": "@id"
    },
    "atLocation": {
      "@id": "prov:atLocation",
      "@type": "@id"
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
    "generatedAtTime": {
      "@id": "prov:generatedAtTime",
      "@type": "xsd:dateTime"
    },
    "invalidatedAtTime": {
      "@id": "prov:invalidatedAtTime",
      "@type": "xsd:dateTime"
    },
    "value": "prov:value",
    "qualifiedPrimarySource": {
      "@id": "prov:qualifiedPrimarySource",
      "@type": "@id"
    },
    "qualifiedQuotation": {
      "@id": "prov:qualifiedQuotation",
      "@type": "@id"
    },
    "qualifiedRevision": {
      "@id": "prov:qualifiedRevision",
      "@type": "@id"
    },
    "qualifiedGeneration": {
      "@id": "prov:qualifiedGeneration",
      "@type": "@id"
    },
    "qualifiedInvalidation": {
      "@id": "prov:qualifiedInvalidation",
      "@type": "@id"
    },
    "qualifiedDerivation": {
      "@id": "prov:qualifiedDerivation",
      "@type": "@id"
    },
    "qualifiedAttribution": {
      "@id": "prov:qualifiedAttribution",
      "@type": "@id"
    },
    "activityType": {
      "@id": "prov:type",
      "@type": "@id"
    },
    "agentType": {
      "@id": "prov:type",
      "@type": "@id"
    },
    "influenceType": {
      "@id": "prov:type",
      "@type": "@id"
    },
    "Activity": "prov:Activity",
    "ActivityInfluence": "prov:ActivityInfluence",
    "Agent": "prov:Agent",
    "AgentInfluence": "prov:AgentInfluence",
    "Association": "prov:Association",
    "Attribution": "prov:Attribution",
    "Bundle": "prov:Bundle",
    "Collection": "prov:Collection",
    "Communication": "prov:Communication",
    "Delegation": "prov:Delegation",
    "Derivation": "prov:Derivation",
    "EmptyCollection": "prov:EmptyCollection",
    "End": "prov:End",
    "Entity": "prov:Entity",
    "EntityInfluence": "prov:EntityInfluence",
    "Generation": "prov:Generation",
    "Influence": "prov:Influence",
    "InstantaneousEvent": "prov:InstantaneousEvent",
    "Invalidation": "prov:Invalidation",
    "Location": "prov:Location",
    "Organization": "prov:Organization",
    "Person": "prov:Person",
    "Plan": "prov:Plan",
    "PrimarySource": "prov:PrimarySource",
    "Quotation": "prov:Quotation",
    "Revision": "prov:Revision",
    "Role": "prov:Role",
    "SoftwareAgent": "prov:SoftwareAgent",
    "Start": "prov:Start",
    "Usage": "prov:Usage",
    "ServiceDescription": "prov:ServiceDescription",
    "DirectQueryService": "prov:DirectQueryService",
    "Accept": "prov:Accept",
    "Contribute": "prov:Contribute",
    "Contributor": "prov:Contributor",
    "Copyright": "prov:Copyright",
    "Create": "prov:Create",
    "Creator": "prov:Creator",
    "Modify": "prov:Modify",
    "Publish": "prov:Publish",
    "Publisher": "prov:Publisher",
    "Replace": "prov:Replace",
    "RightsAssignment": "prov:RightsAssignment",
    "RightsHolder": "prov:RightsHolder",
    "Submit": "prov:Submit",
    "Dictionary": "prov:Dictionary",
    "EmptyDictionary": "prov:EmptyDictionary",
    "KeyEntityPair": "prov:KeyEntityPair",
    "Insertion": "prov:Insertion",
    "Removal": "prov:Removal",
    "atTime": {
      "@id": "prov:atTime",
      "@type": "xsd:dateTime"
    },
    "endedAtTime": {
      "@id": "prov:endedAtTime",
      "@type": "xsd:dateTime"
    },
    "startedAtTime": {
      "@id": "prov:startedAtTime",
      "@type": "xsd:dateTime"
    },
    "provenanceUriTemplate": "prov:provenanceUriTemplate",
    "pairKey": {
      "@id": "prov:pairKey",
      "@type": "rdfs:Literal"
    },
    "removedKey": {
      "@id": "prov:removedKey",
      "@type": "rdfs:Literal"
    },
    "actedOnBehalfOf": {
      "@id": "prov:actedOnBehalfOf",
      "@type": "@id"
    },
    "agent": {
      "@id": "prov:agent",
      "@type": "@id"
    },
    "entity": {
      "@id": "prov:entity",
      "@type": "@id"
    },
    "generated": {
      "@id": "prov:generated",
      "@type": "@id"
    },
    "hadActivity": {
      "@id": "prov:hadActivity",
      "@type": "@id"
    },
    "activity": {
      "@id": "prov:activity",
      "@type": "@id"
    },
    "hadGeneration": {
      "@id": "prov:hadGeneration",
      "@type": "@id"
    },
    "hadPlan": {
      "@id": "prov:hadPlan",
      "@type": "@id"
    },
    "hadRole": {
      "@id": "prov:hadRole",
      "@type": "@id"
    },
    "hadUsage": {
      "@id": "prov:hadUsage",
      "@type": "@id"
    },
    "influenced": {
      "@id": "prov:influenced",
      "@type": "@id"
    },
    "influencer": {
      "@id": "prov:influencer",
      "@type": "@id"
    },
    "invalidated": {
      "@id": "prov:invalidated",
      "@type": "@id"
    },
    "qualifiedAssociation": {
      "@id": "prov:qualifiedAssociation",
      "@type": "@id"
    },
    "qualifiedCommunication": {
      "@id": "prov:qualifiedCommunication",
      "@type": "@id"
    },
    "qualifiedDelegation": {
      "@id": "prov:qualifiedDelegation",
      "@type": "@id"
    },
    "qualifiedEnd": {
      "@id": "prov:qualifiedEnd",
      "@type": "@id"
    },
    "qualifiedStart": {
      "@id": "prov:qualifiedStart",
      "@type": "@id"
    },
    "qualifiedUsage": {
      "@id": "prov:qualifiedUsage",
      "@type": "@id"
    },
    "used": {
      "@id": "prov:used",
      "@type": "@id"
    },
    "wasAssociatedWith": {
      "@id": "prov:wasAssociatedWith",
      "@type": "@id"
    },
    "wasEndedBy": {
      "@id": "prov:wasEndedBy",
      "@type": "@id"
    },
    "wasInformedBy": {
      "@id": "prov:wasInformedBy",
      "@type": "@id"
    },
    "wasStartedBy": {
      "@id": "prov:wasStartedBy",
      "@type": "@id"
    },
    "has_anchor": {
      "@id": "prov:has_anchor",
      "@type": "@id"
    },
    "has_query_service": {
      "@id": "prov:has_query_service",
      "@type": "@id"
    },
    "describesService": {
      "@id": "prov:describesService",
      "@type": "@id"
    },
    "pingback": {
      "@id": "prov:pingback",
      "@type": "@id"
    },
    "dictionary": {
      "@id": "prov:dictionary",
      "@type": "@id"
    },
    "derivedByInsertionFrom": {
      "@id": "prov:derivedByInsertionFrom",
      "@type": "@id"
    },
    "derivedByRemovalFrom": {
      "@id": "prov:derivedByRemovalFrom",
      "@type": "@id"
    },
    "insertedKeyEntityPair": {
      "@id": "prov:insertedKeyEntityPair",
      "@type": "@id"
    },
    "hadDictionaryMember": {
      "@id": "prov:hadDictionaryMember",
      "@type": "@id"
    },
    "pairEntity": {
      "@id": "prov:pairEntity",
      "@type": "@id"
    },
    "qualifiedInsertion": {
      "@id": "prov:qualifiedInsertion",
      "@type": "@id"
    },
    "qualifiedRemoval": {
      "@id": "prov:qualifiedRemoval",
      "@type": "@id"
    },
    "asInBundle": {
      "@id": "prov:asInBundle",
      "@type": "@id"
    },
    "mentionOf": {
      "@id": "prov:mentionOf",
      "@type": "@id"
    },
    "identifier": "crm:P1_is_identified_by",
    "isAbout": {
      "@id": "crm:P129_is_about",
      "@type": "@id"
    },
    "archivalContext": {
      "@id": "dct:relation",
      "@type": "@id"
    },
    "mediaType": "dct:format",
    "persistentIdentifier": "crm:P1_is_identified_by",
    "url": {
      "@id": "dcat:accessURL",
      "@type": "@id"
    },
    "crmdigType": {
      "@id": "rdf:type",
      "@type": "@id"
    },
    "hdtoType": {
      "@id": "rdf:type",
      "@type": "@id"
    },
    "crmType": {
      "@id": "rdf:type",
      "@type": "@id"
    },
    "prov": "http://www.w3.org/ns/prov#",
    "xsd": "http://www.w3.org/2001/XMLSchema#",
    "rdfs": "http://www.w3.org/2000/01/rdf-schema#",
    "dct": "http://purl.org/dc/terms/",
    "rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#",
    "foaf": "http://xmlns.com/foaf/0.1/",
    "schema": "https://schema.org/",
    "wfprov": "http://purl.org/wf4ever/wfprov#",
    "wfdesc": "http://purl.org/wf4ever/wfdesc#",
    "wf4ever": "http://purl.org/wf4ever/wf4ever#",
    "oa": "http://www.w3.org/ns/oa#",
    "crm": "http://www.cidoc-crm.org/cidoc-crm/",
    "dcat": "http://www.w3.org/ns/dcat#",
    "crmdig": "http://www.cidoc-crm.org/extensions/crmdig/",
    "hdto": "http://isl.ics.forth.gr/ontology/echoes/",
    "@version": 1.1
  }
}
```

You can find the full JSON-LD context here:
[context.jsonld](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/archival-document/context.jsonld)

## Sources

* [PDF/A (ISO 19005)](https://www.iso.org/standard/75163.html)
* [LIDO](https://lido-schema.org/)
* [ECHOES D7.1 "The Digital Commons" v1.0 (HDTO)](https://zenodo.org/records/20445938)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-heritage](https://github.com/ogcincubator/bblocks-heritage)
* Path: `_sources/archival-document`

