
# Heritage Audiovisual Resource (Schema)

`ogc.heritage.audiovisual-resource` *v0.1*

An audio or video resource documenting or interpreting a heritage entity (story recording, documentary, drone footage, art film, narrated loop), modelled as a CIDOC-CRM E73 Information Object and the HDTO HC7 Digital Audiovisual Object. Profile of digital-representation.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

## Heritage Audiovisual Resource

An audio, video or image (photograph) resource about a heritage entity: a recorded story, a documentary, drone
footage, an art film, a narrated video loop. It is a profile of
[`digital-representation`](../digital-representation) that fixes the HDTO co-type to
**HC7 Digital Audiovisual Object** and requires an `audio/*`, `video/*` or `image/*` media type.

Optional properties: `title`, `language`, `duration`, `transcriptUri`, `creator`, `contributor`,
`rights`. Provenance (`wasAttributedTo`, `wasGeneratedBy`, `wasDerivedFrom`) is inherited from
PROV-O through `digital-representation`, so recording or editing events and the software or device
used can be attached without new properties here.

Interviews, where consent and an IIIF manifest matter, use the
[`oral-history`](../oral-history) profile of this block.

Motivated by the Timespan Museum (HHAS) and West Highland Museum (WHM) requirements: stories,
drone footage, documentaries, art films and narrated loops that are not interviews.

## Examples

### A recorded story (HHAS)
An audio recording of a story told in Scottish Gaelic, linked to the heritage site it interprets.
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/digital/hhas-story-recording-001",
  "identifier": "HHAS-AV-001",
  "title": "Story recording (Gaelic)",
  "isAbout": "https://heritalise-eccch.eu/resource/site/helmsdale",
  "provType": "Entity",
  "mediaType": "audio/mpeg",
  "language": "gd",
  "duration": "PT7M30S",
  "rights": "https://creativecommons.org/licenses/by-nc/4.0/",
  "crmdigType": "crmdig:D9_Data_Object",
  "hdtoType": "hdto:HC7_Digital_Audiovisual_Object"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/audiovisual-resource/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/digital/hhas-story-recording-001",
  "identifier": "HHAS-AV-001",
  "title": "Story recording (Gaelic)",
  "isAbout": "https://heritalise-eccch.eu/resource/site/helmsdale",
  "provType": "Entity",
  "mediaType": "audio/mpeg",
  "language": "gd",
  "duration": "PT7M30S",
  "rights": "https://creativecommons.org/licenses/by-nc/4.0/",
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
@prefix schema: <https://schema.org/> .

<https://heritalise-eccch.eu/resource/digital/hhas-story-recording-001> a hdto:HC7_Digital_Audiovisual_Object,
        crmdig:D9_Data_Object,
        prov:Entity ;
    dct:format "audio/mpeg" ;
    dct:language "gd" ;
    dct:rights "https://creativecommons.org/licenses/by-nc/4.0/" ;
    dct:title "Story recording (Gaelic)" ;
    crm:P129_is_about <https://heritalise-eccch.eu/resource/site/helmsdale> ;
    crm:P1_is_identified_by "HHAS-AV-001" ;
    schema:duration "PT7M30S" .


```


### Drone footage of a landscape site (HHAS)
A video file captured by drone over an archaeological landscape, attributed to the capturing organization.
#### json
```json
{
  "id": "https://heritalise-eccch.eu/resource/digital/hhas-drone-kilphedir-001",
  "identifier": "HHAS-AV-002",
  "title": "Drone footage, Kilphedir Broch",
  "isAbout": "https://heritalise-eccch.eu/resource/site/kilphedir-broch",
  "provType": "Entity",
  "mediaType": "video/mp4",
  "duration": "PT3M12S",
  "wasAttributedTo": [
    "https://heritalise-eccch.eu/resource/actor/timespan"
  ],
  "crmdigType": "crmdig:D9_Data_Object",
  "hdtoType": "hdto:HC7_Digital_Audiovisual_Object"
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/audiovisual-resource/context.jsonld",
  "id": "https://heritalise-eccch.eu/resource/digital/hhas-drone-kilphedir-001",
  "identifier": "HHAS-AV-002",
  "title": "Drone footage, Kilphedir Broch",
  "isAbout": "https://heritalise-eccch.eu/resource/site/kilphedir-broch",
  "provType": "Entity",
  "mediaType": "video/mp4",
  "duration": "PT3M12S",
  "wasAttributedTo": [
    "https://heritalise-eccch.eu/resource/actor/timespan"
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
@prefix schema: <https://schema.org/> .

<https://heritalise-eccch.eu/resource/digital/hhas-drone-kilphedir-001> a hdto:HC7_Digital_Audiovisual_Object,
        crmdig:D9_Data_Object,
        prov:Entity ;
    dct:format "video/mp4" ;
    dct:title "Drone footage, Kilphedir Broch" ;
    crm:P129_is_about <https://heritalise-eccch.eu/resource/site/kilphedir-broch> ;
    crm:P1_is_identified_by "HHAS-AV-002" ;
    prov:wasAttributedTo <https://heritalise-eccch.eu/resource/actor/timespan> ;
    schema:duration "PT3M12S" .


```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: Heritage Audiovisual Resource
description: 'An audio or video resource documenting or interpreting a heritage entity:
  a recorded story, a documentary, drone footage, an art film, a narrated video loop.
  Profiles digital-representation and fixes its HDTO co-type to HC7 Digital Audiovisual
  Object. The media type must be audio/*, video/* or image/*; duration, language,
  transcript, creator and rights are optional. Interviews with consent handling are
  the oral-history profile of this block.'
allOf:
- $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/digital-representation/schema.yaml
- type: object
  required:
  - mediaType
  properties:
    hdtoType:
      const: hdto:HC7_Digital_Audiovisual_Object
      description: Narrows the inherited hdtoType to HC7 Digital Audiovisual Object
        (HC7 is a subclass of HC5 per D7.1).
    mediaType:
      type: string
      pattern: ^(audio|video|image)/
      description: IANA media type of the recording file (dct:format), e.g. "audio/mp4",
        "audio/mpeg", "video/mp4", or "image/jpeg" for a photograph (HC7 covers photos,
        video and other audiovisual captures). Must be an audio/*, video/* or image/*
        type.
    title:
      type: string
      description: Human-readable title of the resource (dct:title).
      x-jsonld-id: http://purl.org/dc/terms/title
    language:
      type: string
      description: BCP 47 language code of the spoken or written content, e.g. "gd"
        (Scottish Gaelic), "en", "mt" (dct:language).
      x-jsonld-id: http://purl.org/dc/terms/language
    duration:
      type: string
      description: Duration in ISO 8601 duration format (schema:duration), e.g. "PT1H23M45S".
      x-jsonld-id: https://schema.org/duration
    transcriptUri:
      type: string
      format: uri
      description: URI of a text transcript (crm:P70i_is_documented_in).
      x-jsonld-id: http://www.cidoc-crm.org/cidoc-crm/P70i_is_documented_in
      x-jsonld-type: '@id'
    creator:
      oneOf:
      - type: string
        format: uri
      - type: array
        items:
          type: string
          format: uri
      description: URI(s) of the person(s) or organization(s) that made the resource
        (dct:creator), e.g. a filmmaker or storyteller. Use `wasAttributedTo` (inherited
        from PROV-O) for the attribution of the digital asset itself.
      x-jsonld-id: http://purl.org/dc/terms/creator
      x-jsonld-type: '@id'
    contributor:
      oneOf:
      - type: string
        format: uri
      - type: array
        items:
          type: string
          format: uri
      description: URI(s) of other persons or organizations who contributed (dct:contributor),
        e.g. narrator, sound technician, transcriber.
      x-jsonld-id: http://purl.org/dc/terms/contributor
      x-jsonld-type: '@id'
    rights:
      type: string
      description: Licence or copyright statement (dct:rights), e.g. a Creative Commons
        URI.
      x-jsonld-id: http://purl.org/dc/terms/rights
x-jsonld-prefixes:
  dct: http://purl.org/dc/terms/
  schema: https://schema.org/
  crm: http://www.cidoc-crm.org/cidoc-crm/
x-bblocks-metadata:
  itemIdentifier: ogc.heritage.audiovisual-resource
  register: https://ogcincubator.github.io/bblocks-heritage/build/register.json
  version: '0.1'
  dateOfLastChange: '2026-12-09'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/audiovisual-resource/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/audiovisual-resource/schema.yaml)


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
    "title": "dct:title",
    "language": "dct:language",
    "duration": "schema:duration",
    "transcriptUri": {
      "@id": "crm:P70i_is_documented_in",
      "@type": "@id"
    },
    "creator": {
      "@id": "dct:creator",
      "@type": "@id"
    },
    "contributor": {
      "@id": "dct:contributor",
      "@type": "@id"
    },
    "rights": "dct:rights",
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
[context.jsonld](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/audiovisual-resource/context.jsonld)

## Sources

* [ECHOES D7.1 "The Digital Commons" v1.0 (HDTO), HC7 Digital Audiovisual Object](https://zenodo.org/records/20445938)
* [CIDOC-CRM E73 Information Object](https://cidoc-crm.org/html/cidoc_crm_v7.1.3.html#E73)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-heritage](https://github.com/ogcincubator/bblocks-heritage)
* Path: `_sources/audiovisual-resource`

