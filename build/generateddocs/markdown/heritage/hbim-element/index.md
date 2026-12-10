
# HBIM Element (Schema)

`ogc.heritage.hbim-element` *v0.1*

A digital-representation profile for a building element exported from an HBIM model: its IFC identity (GlobalId, class, tag, STEP line), the model it comes from, the original category, family and type labels, and selected IFC properties with their original lexical values and units. Makes no claim about which room, heritage object or classification the element belongs to.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

# HBIM Element

A **HBIM Element** is the digital representation of one element of a heritage BIM model, as exported
to IFC and read from the model: its IFC identity, the original naming of its category, family and type,
and selected IFC properties. It profiles [`digital-representation`](bblocks://ogc.heritage.digital-representation)
and is typed HDTO HC5 (HDTO has no HBIM element class; HC8 3D Model is reserved for whole outputs with
their own identity).

## What it does not assert

An exported element is often not yet mapped to a space, a managed heritage object or a classification
(modelling can predate the information architecture). This block does not infer such links from a label,
a model storey or an IFC containment edge. `isAbout` is optional and stays absent until an assignment is
established; candidate classifications belong in a separate, status-bearing record.

## Properties

| Property | Required | Notes |
|---|---|---|
| `ifcGlobalId` | yes | 22-character IFC GlobalId |
| `ifcClass` | yes | IFC entity class as exported (`IFCSLAB`) |
| `ifcStepId`, `ifcTag` | no | STEP line number; IFC `Tag` attribute (not a native Revit id) |
| `modelIdentifier`, `modelSha256` | no | The IFC export the element comes from |
| `sourceCategory`, `sourceFamilyName`, `sourceTypeName` | no | Original labels in the source model |
| `ifcProperties[]` | no | Property set, name, IFC value type, value, original lexical value, unit |

Lengths and counts keep the unit of the model's unit definition; Booleans have no unit. The original
lexical value (`.F.`, `150.`) is kept next to the typed value so a consumer can recover exactly what the
model said.

## Vocabulary

The `hbim:` terms are defined by the [HBIM Ontology](bblocks://ogc.heritage.ontologies.hbim), published at
`https://w3id.org/ogc/hosted/heritalise/hbim`. Where a published term fits, it is used instead:
the identifier is also a `crm:P1_is_identified_by` (`hbim:ifcGlobalId` is a sub-property of it), and the
value of an IFC property occurrence is `rdf:value`. The IFC class stays a
string; no published vocabulary resolves it independently of the IFC schema version.

## Examples

### Unmapped stair element with typed IFC properties (synthetic)
A stair exported from a synthetic HBIM model. No space, object or classification is assigned, so `isAbout` is absent. The riser count keeps its unit symbol `1`, the riser height its length unit, and the Boolean flag has a null unit.
#### json
```json
{
  "provType": "Entity",
  "id": "https://example.org/synthetic/hbim-element/SynGuid000000000000001",
  "identifier": "SynGuid000000000000001",
  "crmdigType": "crmdig:D9_Data_Object",
  "hdtoType": "hdto:HC5_Digital_Representation",
  "ifcGlobalId": "SynGuid000000000000001",
  "ifcClass": "IFCSTAIR",
  "ifcStepId": "2011",
  "ifcTag": "902001",
  "modelIdentifier": "SYN-MODEL-EXAMPLE_Complete",
  "sourceCategory": "Stairs",
  "sourceFamilyName": "Stair",
  "sourceTypeName": "SYN_Stair_Type_A",
  "ifcProperties": [
    {"propertySet": "Pset_StairCommon", "propertyName": "IsExternal", "valueType": "IFCBOOLEAN", "value": false, "lexicalValue": ".F.", "unit": null},
    {"propertySet": "Pset_StairCommon", "propertyName": "NumberOfRiser", "valueType": "IFCCOUNTMEASURE", "value": 4, "lexicalValue": "4.", "unit": "1"},
    {"propertySet": "Pset_StairCommon", "propertyName": "RiserHeight", "valueType": "IFCPOSITIVELENGTHMEASURE", "value": 150.0, "lexicalValue": "150.", "unit": "mm"}
  ]
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/hbim-element/context.jsonld",
  "provType": "Entity",
  "id": "https://example.org/synthetic/hbim-element/SynGuid000000000000001",
  "identifier": "SynGuid000000000000001",
  "crmdigType": "crmdig:D9_Data_Object",
  "hdtoType": "hdto:HC5_Digital_Representation",
  "ifcGlobalId": "SynGuid000000000000001",
  "ifcClass": "IFCSTAIR",
  "ifcStepId": "2011",
  "ifcTag": "902001",
  "modelIdentifier": "SYN-MODEL-EXAMPLE_Complete",
  "sourceCategory": "Stairs",
  "sourceFamilyName": "Stair",
  "sourceTypeName": "SYN_Stair_Type_A",
  "ifcProperties": [
    {
      "propertySet": "Pset_StairCommon",
      "propertyName": "IsExternal",
      "valueType": "IFCBOOLEAN",
      "value": false,
      "lexicalValue": ".F.",
      "unit": null
    },
    {
      "propertySet": "Pset_StairCommon",
      "propertyName": "NumberOfRiser",
      "valueType": "IFCCOUNTMEASURE",
      "value": 4,
      "lexicalValue": "4.",
      "unit": "1"
    },
    {
      "propertySet": "Pset_StairCommon",
      "propertyName": "RiserHeight",
      "valueType": "IFCPOSITIVELENGTHMEASURE",
      "value": 150.0,
      "lexicalValue": "150.",
      "unit": "mm"
    }
  ]
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix crmdig: <http://www.cidoc-crm.org/extensions/crmdig/> .
@prefix hbim: <https://w3id.org/ogc/hosted/heritalise/hbim/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .
@prefix prov: <http://www.w3.org/ns/prov#> .
@prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

<https://example.org/synthetic/hbim-element/SynGuid000000000000001> a hdto:HC5_Digital_Representation,
        crmdig:D9_Data_Object,
        prov:Entity ;
    crm:P1_is_identified_by "SynGuid000000000000001" ;
    hbim:ifcClass "IFCSTAIR" ;
    hbim:ifcGlobalId "SynGuid000000000000001" ;
    hbim:ifcProperty [ rdf:value 1.5e+02 ;
            hbim:lexicalValue "150." ;
            hbim:propertyName "RiserHeight" ;
            hbim:propertySet "Pset_StairCommon" ;
            hbim:unit "mm" ;
            hbim:valueType "IFCPOSITIVELENGTHMEASURE" ],
        [ rdf:value false ;
            hbim:lexicalValue ".F." ;
            hbim:propertyName "IsExternal" ;
            hbim:propertySet "Pset_StairCommon" ;
            hbim:valueType "IFCBOOLEAN" ],
        [ rdf:value 4 ;
            hbim:lexicalValue "4." ;
            hbim:propertyName "NumberOfRiser" ;
            hbim:propertySet "Pset_StairCommon" ;
            hbim:unit "1" ;
            hbim:valueType "IFCCOUNTMEASURE" ] ;
    hbim:ifcStepId "2011" ;
    hbim:ifcTag "902001" ;
    hbim:modelIdentifier "SYN-MODEL-EXAMPLE_Complete" ;
    hbim:sourceCategory "Stairs" ;
    hbim:sourceFamilyName "Stair" ;
    hbim:sourceTypeName "SYN_Stair_Type_A" .


```


### Unmapped floor element with a single Boolean property (synthetic)
A floor slab with only a `false` Boolean property. A false flag is not a missing one.
#### json
```json
{
  "provType": "Entity",
  "id": "https://example.org/synthetic/hbim-element/SynGuid000000000000002",
  "identifier": "SynGuid000000000000002",
  "crmdigType": "crmdig:D9_Data_Object",
  "hdtoType": "hdto:HC5_Digital_Representation",
  "ifcGlobalId": "SynGuid000000000000002",
  "ifcClass": "IFCSLAB",
  "ifcTag": "902002",
  "sourceCategory": "Floors",
  "sourceFamilyName": "Floor",
  "sourceTypeName": "SYN_Floor_Type_B",
  "ifcProperties": [
    {"propertySet": "Pset_SlabCommon", "propertyName": "LoadBearing", "valueType": "IFCBOOLEAN", "value": false, "lexicalValue": ".F.", "unit": null}
  ]
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/hbim-element/context.jsonld",
  "provType": "Entity",
  "id": "https://example.org/synthetic/hbim-element/SynGuid000000000000002",
  "identifier": "SynGuid000000000000002",
  "crmdigType": "crmdig:D9_Data_Object",
  "hdtoType": "hdto:HC5_Digital_Representation",
  "ifcGlobalId": "SynGuid000000000000002",
  "ifcClass": "IFCSLAB",
  "ifcTag": "902002",
  "sourceCategory": "Floors",
  "sourceFamilyName": "Floor",
  "sourceTypeName": "SYN_Floor_Type_B",
  "ifcProperties": [
    {
      "propertySet": "Pset_SlabCommon",
      "propertyName": "LoadBearing",
      "valueType": "IFCBOOLEAN",
      "value": false,
      "lexicalValue": ".F.",
      "unit": null
    }
  ]
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix crmdig: <http://www.cidoc-crm.org/extensions/crmdig/> .
@prefix hbim: <https://w3id.org/ogc/hosted/heritalise/hbim/> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .
@prefix prov: <http://www.w3.org/ns/prov#> .
@prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

<https://example.org/synthetic/hbim-element/SynGuid000000000000002> a hdto:HC5_Digital_Representation,
        crmdig:D9_Data_Object,
        prov:Entity ;
    crm:P1_is_identified_by "SynGuid000000000000002" ;
    hbim:ifcClass "IFCSLAB" ;
    hbim:ifcGlobalId "SynGuid000000000000002" ;
    hbim:ifcProperty [ rdf:value false ;
            hbim:lexicalValue ".F." ;
            hbim:propertyName "LoadBearing" ;
            hbim:propertySet "Pset_SlabCommon" ;
            hbim:valueType "IFCBOOLEAN" ] ;
    hbim:ifcTag "902002" ;
    hbim:sourceCategory "Floors" ;
    hbim:sourceFamilyName "Floor" ;
    hbim:sourceTypeName "SYN_Floor_Type_B" .


```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: HBIM Element
description: 'A `digital-representation` (HDTO HC5) for one element of an HBIM model,
  identified by its IFC

  GlobalId. It records what the model says about the element (IFC class, tag, STEP
  line, original

  category, family and type labels, selected IFC properties) and which model export
  it comes from.


  `isAbout` is optional and usually absent: an exported element is often not yet assigned
  to a

  space, a managed heritage object or a classification, and this block does not infer
  one from a

  label, a storey or an IFC containment edge. When an assignment is established, `isAbout`
  carries

  it.

  '
allOf:
- $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/digital-representation/schema.yaml
- type: object
  required:
  - ifcGlobalId
  - ifcClass
  properties:
    hdtoType:
      const: hdto:HC5_Digital_Representation
      description: Fixed to HC5. An HBIM element is a digital representation, not
        a 3D model in its own right (HC8 is the output with its own identity).
    ifcGlobalId:
      type: string
      pattern: ^[0-9A-Za-z_$]{22}$
      description: The element's IFC GlobalId (22-character compressed GUID).
      x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/ifcGlobalId
    ifcClass:
      type: string
      minLength: 1
      description: IFC entity class as exported, e.g. `IFCSLAB`.
      x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/ifcClass
    ifcStepId:
      type: string
      minLength: 1
      description: Number of the entity's line in the IFC STEP file, without the leading
        `#`.
      x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/ifcStepId
    ifcTag:
      type: string
      minLength: 1
      description: The IFC `Tag` attribute. An IFC attribute only, not a native Revit
        identifier.
      x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/ifcTag
    modelIdentifier:
      type: string
      minLength: 1
      description: Identifier of the IFC export the element comes from.
      x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/modelIdentifier
    modelSha256:
      type: string
      pattern: ^[0-9a-f]{64}$
      description: SHA-256 digest of the IFC export.
      x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/modelSha256
    sourceCategory:
      type: string
      description: Original category name in the source model, e.g. `Floors`.
      x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/sourceCategory
    sourceFamilyName:
      type: string
      description: Original family name in the source model.
      x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/sourceFamilyName
    sourceTypeName:
      type: string
      description: Original type name in the source model.
      x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/sourceTypeName
    ifcProperties:
      type: array
      description: 'Selected IFC property occurrences, one per property in a property
        set. A zero or false value, an empty value and a missing property are different
        things: do not substitute one for another.'
      items:
        type: object
        required:
        - propertySet
        - propertyName
        - valueType
        - value
        properties:
          propertySet:
            type: string
            minLength: 1
            description: Name of the property set, e.g. `Pset_StairCommon`.
            x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/propertySet
          propertyName:
            type: string
            minLength: 1
            x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/propertyName
          valueType:
            type: string
            minLength: 1
            description: IFC value type, e.g. `IFCBOOLEAN`, `IFCCOUNTMEASURE`.
            x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/valueType
          value:
            type:
            - number
            - boolean
            description: The value as a number or boolean.
            x-jsonld-id: http://www.w3.org/1999/02/22-rdf-syntax-ns#value
          lexicalValue:
            type: string
            description: The value as written in the IFC file, e.g. `.F.` or `150.`.
            x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/lexicalValue
          unit:
            type:
            - string
            - 'null'
            description: Unit symbol from the model's unit definition (`mm` for lengths
              in the sampled model, `1` for counts), or null when the value has no
              unit (Booleans).
            x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/unit
      x-jsonld-id: https://w3id.org/ogc/hosted/heritalise/hbim/ifcProperty
      x-jsonld-container: '@set'
x-jsonld-prefixes:
  hbim: https://w3id.org/ogc/hosted/heritalise/hbim/
  rdf: http://www.w3.org/1999/02/22-rdf-syntax-ns#
  dct: http://purl.org/dc/terms/
x-bblocks-metadata:
  itemIdentifier: ogc.heritage.hbim-element
  register: https://ogcincubator.github.io/bblocks-heritage/build/register.json
  version: '0.1'
  dateOfLastChange: '2026-12-10'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/hbim-element/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/hbim-element/schema.yaml)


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
    "ifcGlobalId": "hbim:ifcGlobalId",
    "ifcClass": "hbim:ifcClass",
    "ifcStepId": "hbim:ifcStepId",
    "ifcTag": "hbim:ifcTag",
    "modelIdentifier": "hbim:modelIdentifier",
    "modelSha256": "hbim:modelSha256",
    "sourceCategory": "hbim:sourceCategory",
    "sourceFamilyName": "hbim:sourceFamilyName",
    "sourceTypeName": "hbim:sourceTypeName",
    "ifcProperties": {
      "@context": {
        "propertySet": "hbim:propertySet",
        "propertyName": "hbim:propertyName",
        "valueType": "hbim:valueType",
        "value": "rdf:value",
        "lexicalValue": "hbim:lexicalValue",
        "unit": "hbim:unit"
      },
      "@id": "hbim:ifcProperty",
      "@container": "@set"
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
    "hbim": "https://w3id.org/ogc/hosted/heritalise/hbim/",
    "@version": 1.1
  }
}
```

You can find the full JSON-LD context here:
[context.jsonld](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/hbim-element/context.jsonld)

## Sources

* [ISO 16739-1 Industry Foundation Classes (IFC)](https://standards.buildingsmart.org/IFC/)
* [ECHOES D7.1 "The Digital Commons" v1.0 (HDTO)](https://zenodo.org/records/20445938)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-heritage](https://github.com/ogcincubator/bblocks-heritage)
* Path: `_sources/hbim-element`

