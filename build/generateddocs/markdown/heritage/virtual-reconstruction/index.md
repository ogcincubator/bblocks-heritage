
# Heritage Virtual Reconstruction (Schema)

`ogc.heritage.virtual-reconstruction` *v0.1*

A digital reconstruction of a heritage site, building or object as it may have been at a stated period, with the evidence it rests on, typed as HDTO HC7 (which D7.1 reserves for VR/AR products). Profile of digital-representation; a local extension, since HDTO v1.1 has no reconstruction class.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

## Heritage Virtual Reconstruction

A reconstruction is an interpretation, not a record: it shows how a place or object may have looked
at some period, on the strength of evidence. This is a profile of
[`digital-representation`](../digital-representation) with the HDTO co-type **HC7**, not
[`three-d-model`](../three-d-model) (HC8): D7.1 gives VR and AR products to HC7 because they may
contain information unrelated to the current state of the entity, whereas HC8 is a model produced
by digitization or acquisition of what exists. It reuses `three-d-model`'s media types and adds two
things:

- `depictedPeriod` (`dct:temporal`): the period it shows.
- `wasDerivedFrom` (inherited from PROV-O, at least one required): what it rests on. Point it at
  surveys, records, or a [`heritage-proposition-set`](../heritage-proposition-set) that documents
  the argument (HC16, with HC17 inference as the structure HDTO offers for this).

**Local extension.** HDTO v1.1 has no reconstruction or hypothesis class; HC9 Study mentions a 3D
reconstitution only as an example of a study. Revisit this block if a later HDTO adds one.

**Formats.** glTF, OBJ and 3D Tiles as in `three-d-model`, plus Unreal Engine packages as
`application/x-unreal-asset`, an unregistered placeholder type (IANA has none). Real or virtual
photosphere tours are an [`aggregation`](../aggregation) of photospheres, not a new block.

**Known gap.** Nothing in the RDF marks an instance as a reconstruction rather than any other HC7
object, apart from `depictedPeriod`; a marker concept URI would fix that.

Recording the software that produced the reconstruction ([`software-agent`](../software-agent)) and
the capture event is recommended, not required.

Motivated by the Timespan Museum (HHAS) requirements: Unreal Engine reconstructions of Kilphedir
Broch, Beatrice field, Auliston, Fort William and Helmsdale in 1890.

## Examples

### Reconstruction of Helmsdale in 1890 (HHAS)
A glTF export of a reconstruction, with the period it depicts and two pieces of evidence.
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/digital/hhas-reconstruction-helmsdale-1890",
  "provType": "Entity",
  "identifier": "HHAS-REC-001",
  "isAbout": "https://heritalise-eccch.eu/resource/site/helmsdale",
  "mediaType": "model/gltf-binary",
  "depictedPeriod": "Helmsdale in 1890",
  "wasDerivedFrom": [
    "https://heritalise-eccch.eu/resource/photo/helmsdale-harbour-1890s",
    "https://heritalise-eccch.eu/resource/document/helmsdale-plan-1891"
  ],
  "crmdigType": "crmdig:D9_Data_Object",
  "hdtoType": "hdto:HC7_Digital_Audiovisual_Object"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/virtual-reconstruction/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/digital/hhas-reconstruction-helmsdale-1890",
  "provType": "Entity",
  "identifier": "HHAS-REC-001",
  "isAbout": "https://heritalise-eccch.eu/resource/site/helmsdale",
  "mediaType": "model/gltf-binary",
  "depictedPeriod": "Helmsdale in 1890",
  "wasDerivedFrom": [
    "https://heritalise-eccch.eu/resource/photo/helmsdale-harbour-1890s",
    "https://heritalise-eccch.eu/resource/document/helmsdale-plan-1891"
  ],
  "crmdigType": "crmdig:D9_Data_Object",
  "hdtoType": "hdto:HC7_Digital_Audiovisual_Object"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix crmdig: <http://www.cidoc-crm.org/extensions/crmdig/> .
@prefix dct: <http://purl.org/dc/terms/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .
@prefix prov: <http://www.w3.org/ns/prov#> .

<https://heritalise-eccch.eu/resource/digital/hhas-reconstruction-helmsdale-1890> a hdto:HC7_Digital_Audiovisual_Object,
        crmdig:D9_Data_Object,
        prov:Entity ;
    dct:format "model/gltf-binary" ;
    dct:temporal "Helmsdale in 1890" ;
    crm:P129_is_about <https://heritalise-eccch.eu/resource/site/helmsdale> ;
    crm:P1_is_identified_by "HHAS-REC-001" ;
    prov:wasDerivedFrom <https://heritalise-eccch.eu/resource/document/helmsdale-plan-1891>,
        <https://heritalise-eccch.eu/resource/photo/helmsdale-harbour-1890s> .


```


### Reconstruction of an Iron Age roundhouse (HHAS)
A reconstruction attributed to the software it was built with, based on an excavation record.
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/digital/hhas-reconstruction-roundhouse",
  "provType": "Entity",
  "identifier": "HHAS-REC-002",
  "isAbout": "https://heritalise-eccch.eu/resource/site/kilphedir-broch",
  "mediaType": "model/gltf-binary",
  "depictedPeriod": "Iron Age",
  "wasDerivedFrom": [
    "https://heritalise-eccch.eu/resource/document/kilphedir-excavation-record"
  ],
  "wasAttributedTo": [
    "https://heritalise-eccch.eu/resource/software/unreal-engine-5"
  ],
  "crmdigType": "crmdig:D9_Data_Object",
  "hdtoType": "hdto:HC7_Digital_Audiovisual_Object"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/virtual-reconstruction/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/digital/hhas-reconstruction-roundhouse",
  "provType": "Entity",
  "identifier": "HHAS-REC-002",
  "isAbout": "https://heritalise-eccch.eu/resource/site/kilphedir-broch",
  "mediaType": "model/gltf-binary",
  "depictedPeriod": "Iron Age",
  "wasDerivedFrom": [
    "https://heritalise-eccch.eu/resource/document/kilphedir-excavation-record"
  ],
  "wasAttributedTo": [
    "https://heritalise-eccch.eu/resource/software/unreal-engine-5"
  ],
  "crmdigType": "crmdig:D9_Data_Object",
  "hdtoType": "hdto:HC7_Digital_Audiovisual_Object"
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix crmdig: <http://www.cidoc-crm.org/extensions/crmdig/> .
@prefix dct: <http://purl.org/dc/terms/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .
@prefix prov: <http://www.w3.org/ns/prov#> .

<https://heritalise-eccch.eu/resource/digital/hhas-reconstruction-roundhouse> a hdto:HC7_Digital_Audiovisual_Object,
        crmdig:D9_Data_Object,
        prov:Entity ;
    dct:format "model/gltf-binary" ;
    dct:temporal "Iron Age" ;
    crm:P129_is_about <https://heritalise-eccch.eu/resource/site/kilphedir-broch> ;
    crm:P1_is_identified_by "HHAS-REC-002" ;
    prov:wasAttributedTo <https://heritalise-eccch.eu/resource/software/unreal-engine-5> ;
    prov:wasDerivedFrom <https://heritalise-eccch.eu/resource/document/kilphedir-excavation-record> .


```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: Heritage Virtual Reconstruction
description: 'A digital reconstruction of a heritage site, building or object as it
  may have been at a stated period: a modelled scene, a game-engine build, a 3D model
  of a lost state. Profiles digital-representation and fixes the HDTO co-type to HC7:
  D7.1''s HC7 scope note places VR and AR products there, because they may contain
  information unrelated to the current state of the entity, which is what distinguishes
  them from HC8 3D models of what survives. Requires the period it depicts and the
  evidence it is derived from (`wasDerivedFrom`, inherited from PROV-O), so a reconstruction
  is never mistaken for a record of what survives. HDTO v1.1 has no reconstruction
  or hypothesis class; this block is a local extension.'
allOf:
- $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/digital-representation/schema.yaml
- type: object
  required:
  - isAbout
  - mediaType
  - depictedPeriod
  - wasDerivedFrom
  properties:
    hdtoType:
      const: hdto:HC7_Digital_Audiovisual_Object
      description: Narrows the inherited hdtoType to HC7 Digital Audiovisual Object
        (HC7 is a subclass of HC5 per D7.1), the class D7.1 gives to VR/AR products.
    mediaType:
      type: string
      enum:
      - model/gltf-binary
      - model/gltf+json
      - model/obj
      - application/json
      - application/x-unreal-asset
      description: '`model/gltf-binary` (.glb) or `model/gltf+json` (.gltf) for glTF
        2.0, `model/obj` for Wavefront OBJ, `application/json` for an OGC 3D Tiles
        tileset, or `application/x-unreal-asset` for an Unreal Engine asset or project
        package. The last has no IANA registration; the `x-` form is a placeholder
        until one exists.'
    depictedPeriod:
      type: string
      description: The period or date the reconstruction depicts, free text or a period
        term (e.g. "Iron Age", "Helmsdale in 1890", "c. 600 BC"). Maps to dct:temporal.
      x-jsonld-id: http://purl.org/dc/terms/temporal
    wasDerivedFrom:
      type: array
      minItems: 1
      description: URI(s) of the evidence the reconstruction is based on (surveys,
        excavation records, photographs, documents, or a heritage-proposition-set
        documenting the interpretive argument). Inherited from PROV-O; at least one
        is required here.
x-jsonld-prefixes:
  dct: http://purl.org/dc/terms/
x-bblocks-metadata:
  itemIdentifier: ogc.heritage.virtual-reconstruction
  register: https://ogcincubator.github.io/bblocks-heritage/build/register.json
  version: '0.1'
  dateOfLastChange: '2026-12-09'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/virtual-reconstruction/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/virtual-reconstruction/schema.yaml)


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
    "depictedPeriod": "dct:temporal",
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
[context.jsonld](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/virtual-reconstruction/context.jsonld)

## Sources

* [ECHOES D7.1 "The Digital Commons" v1.0 (HDTO)](https://zenodo.org/records/20445938)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-heritage](https://github.com/ogcincubator/bblocks-heritage)
* Path: `_sources/virtual-reconstruction`

