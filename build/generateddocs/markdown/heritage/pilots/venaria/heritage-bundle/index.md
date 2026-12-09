
# Venaria Pilot Heritage Bundle (Schema)

`ogc.heritage.pilots.venaria.heritage-bundle` *v0.1*

A bundle of instances of the heritage register's blocks produced from the Venaria pilot exchange dataset: architectural spaces, historical places with unconfirmed candidate links, archival photographs and documents, documentary claims, HBIM elements and managed objects, with classification terms as SKOS concepts. A container only: each member is validated, and uplifted, by its own block.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

# Venaria Pilot Heritage Bundle

The target of the `to-heritage-bundle` transform of
[`pilots.venaria.exchange-dataset`](bblocks://ogc.heritage.pilots.venaria.exchange-dataset).
It is a container: one array per member block, no JSON-LD context of its own. Heterogeneous members
cannot share one context (the feature blocks and the flat blocks alias `type` differently), so each
member is uplifted with its own block's context and the resulting graphs are merged.

## Modelling decisions

| Source | Becomes | Notes |
|---|---|---|
| current space | `architectural-space` | Formal code is the identifier; source and entity codes are alternative identifiers (text, so `002` keeps its zeros). Guide names are titles; historical names go to `historicalNames`. Building URI is minted from the building code, no building record is emitted |
| historical room and its bridge | `historical-place` | The bridge is `currentEquivalent` with `mappingConfidence: unconfirmed`. Read the confidence next to the link |
| photograph | `audiovisual-resource` | Filed under a historical room through `archivalContext` (`dct:relation`). No `isAbout`: filing is not depiction |
| document pointer | `digital-representation` | |
| document source | `source-carrier` | Carrier kind unknown (no `carrierType`), modelled as a carrier because `historical-statement.sourceRecord` expects one. An untitled source is labelled by its UID, never by a borrowed title |
| documentary claim | `historical-statement` | Claim text, native status and disposition are not carried. `confidence` is `unconfirmed`: nobody has assessed the claim |
| HBIM element | `hbim-element` | No `isAbout` until the source assigns one |
| managed object | `human-made-object` | Location is the registered space; type is its classification term |
| HMD term, Family, Type | SKOS concept | Type is narrower than its Family (`broadMatch`); Family to HMD term is only `relatedMatch`. The match terms are used because `ogc.skos.concept` maps `broaderConcepts` and `relatedConcepts` to `skos:broaderConcepts` and `skos:relatedConcepts`, which SKOS does not define; report upstream |

Not carried: source selectors, digests of source editions, mapping-state fields, schedule cells,
candidate classification hints for HBIM elements, and the export source families and types. They remain
in the exchange dataset.

## Placeholder namespace

Record URIs use `https://example.org/pilots/venaria/`. It is a constant in the transform; replace it when
a namespace is agreed.

## Examples

### Synthetic Venaria-style bundle
The output of the `to-heritage-bundle` transform applied to the synthetic exchange dataset. All identifiers, names and numbers are invented.
#### json
```json
{
  "graph": [
    {
      "type": "Feature",
      "id": "https://example.org/pilots/venaria/spaces/L1-SYN0001",
      "geometry": null,
      "properties": {
        "choType": "HumanMadeObject",
        "hdtoType": "hdto:HC3_Tangible_Heritage_Entity",
        "identifier": "SYN-ALP-L1-0001",
        "title": "Sala di Prova",
        "alternativeIdentifiers": [
          "R1",
          "L1-SYN0001"
        ],
        "parentBuilding": "https://example.org/pilots/venaria/building/ALP",
        "alternativeTitles": [
          {
            "value": "Test Hall",
            "language": "en"
          }
        ],
        "floorLevel": "Example main level",
        "historicalNames": [
          {
            "name": "Sala di Prova",
            "source": "SYN-MAP-A"
          }
        ]
      }
    },
    {
      "type": "Feature",
      "id": "https://example.org/pilots/venaria/spaces/L1-SYN0002",
      "geometry": null,
      "properties": {
        "choType": "HumanMadeObject",
        "hdtoType": "hdto:HC3_Tangible_Heritage_Entity",
        "identifier": "SYN-BET-L1-0002",
        "title": "SYN-BET-L1-0002",
        "alternativeIdentifiers": [
          "R2",
          "L1-SYN0002"
        ],
        "parentBuilding": "https://example.org/pilots/venaria/building/BET"
      }
    },
    {
      "type": "Feature",
      "id": "https://example.org/pilots/venaria/spaces/L1-SYN0003",
      "geometry": null,
      "properties": {
        "choType": "HumanMadeObject",
        "hdtoType": "hdto:HC3_Tangible_Heritage_Entity",
        "identifier": "SYN-GAM-L1-0003",
        "title": "SYN-GAM-L1-0003",
        "alternativeIdentifiers": [
          "007",
          "L1-SYN0003"
        ],
        "parentBuilding": "https://example.org/pilots/venaria/building/GAM",
        "floorLevel": "Example ground level"
      }
    },
    {
      "type": "Feature",
      "id": "https://example.org/pilots/venaria/historical_spaces/9001",
      "geometry": null,
      "properties": {
        "crmType": "crm:E53_Place",
        "identifier": "9001",
        "name": "Sala di prova storica",
        "mappingConfidence": "unconfirmed",
        "currentEquivalent": "https://example.org/pilots/venaria/spaces/L1-SYN0001"
      }
    },
    {
      "type": "Feature",
      "id": "https://example.org/pilots/venaria/historical_spaces/9002",
      "geometry": null,
      "properties": {
        "crmType": "crm:E53_Place",
        "identifier": "9002",
        "name": "Loggia di esempio",
        "mappingConfidence": "unconfirmed",
        "currentEquivalent": "https://example.org/pilots/venaria/spaces/L1-SYN0002"
      }
    },
    {
      "provType": "Entity",
      "id": "https://example.org/pilots/venaria/photographs/SYN-INV-000001",
      "identifier": "SYN-INV-000001",
      "mediaType": "image/jpeg",
      "crmdigType": "crmdig:D9_Data_Object",
      "hdtoType": "hdto:HC7_Digital_Audiovisual_Object",
      "archivalContext": "https://example.org/pilots/venaria/historical_spaces/9001"
    },
    {
      "provType": "Entity",
      "id": "https://example.org/pilots/venaria/photographs/SYN-INV-000002",
      "identifier": "SYN-INV-000002",
      "mediaType": "image/jpeg",
      "crmdigType": "crmdig:D9_Data_Object",
      "hdtoType": "hdto:HC7_Digital_Audiovisual_Object",
      "archivalContext": "https://example.org/pilots/venaria/historical_spaces/9001"
    },
    {
      "provType": "Entity",
      "id": "https://example.org/pilots/venaria/photographs/SYN-INV-000003",
      "identifier": "SYN-INV-000003",
      "mediaType": "image/jpeg",
      "crmdigType": "crmdig:D9_Data_Object",
      "hdtoType": "hdto:HC7_Digital_Audiovisual_Object",
      "archivalContext": "https://example.org/pilots/venaria/historical_spaces/9002"
    },
    {
      "provType": "Entity",
      "id": "https://example.org/pilots/venaria/documents/syn-doc-0001",
      "identifier": "SYN-REC-0001",
      "crmdigType": "crmdig:D9_Data_Object",
      "hdtoType": "hdto:HC5_Digital_Representation",
      "archivalContext": "https://example.org/pilots/venaria/historical_spaces/9001"
    },
    {
      "type": "SourceCarrier",
      "id": "https://example.org/pilots/venaria/documents/syn-doc-0002",
      "crmType": "crm:E22_Human-Made_Object",
      "title": "syn-doc-0002"
    },
    {
      "type": "SourceCarrier",
      "id": "https://example.org/pilots/venaria/documents/syn-doc-0003",
      "crmType": "crm:E22_Human-Made_Object",
      "title": "syn-doc-0003"
    },
    {
      "type": "HistoricalStatement",
      "id": "https://example.org/pilots/venaria/documentary_claims/SYN-REL-0001",
      "statementType": "synthetic index relation",
      "sourceRecord": "https://example.org/pilots/venaria/documents/syn-doc-0002",
      "confidence": "unconfirmed",
      "describedObject": "https://example.org/pilots/venaria/historical_spaces/9002",
      "datePeriod": "1990-01-02"
    },
    {
      "type": "HistoricalStatement",
      "id": "https://example.org/pilots/venaria/documentary_claims/SYN-REL-0002",
      "statementType": "synthetic index relation",
      "sourceRecord": "https://example.org/pilots/venaria/documents/syn-doc-0003",
      "confidence": "unconfirmed",
      "describedObject": "https://example.org/pilots/venaria/historical_spaces/9002",
      "datePeriod": "1991-03-04"
    },
    {
      "provType": "Entity",
      "id": "https://example.org/pilots/venaria/hbim_elements/SynGuid000000000000001",
      "identifier": "SynGuid000000000000001",
      "crmdigType": "crmdig:D9_Data_Object",
      "hdtoType": "hdto:HC5_Digital_Representation",
      "ifcGlobalId": "SynGuid000000000000001",
      "ifcClass": "IFCSTAIR",
      "ifcStepId": "2011",
      "ifcTag": "902001",
      "modelIdentifier": "SYN-MODEL-EXAMPLE_Complete",
      "modelSha256": "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef",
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
    },
    {
      "provType": "Entity",
      "id": "https://example.org/pilots/venaria/hbim_elements/SynGuid000000000000002",
      "identifier": "SynGuid000000000000002",
      "crmdigType": "crmdig:D9_Data_Object",
      "hdtoType": "hdto:HC5_Digital_Representation",
      "ifcGlobalId": "SynGuid000000000000002",
      "ifcClass": "IFCSLAB",
      "ifcStepId": "2012",
      "ifcTag": "902002",
      "modelIdentifier": "SYN-MODEL-EXAMPLE_Complete",
      "modelSha256": "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef",
      "sourceCategory": "Floors",
      "sourceFamilyName": "Floor",
      "sourceTypeName": "SYN_Floor_Type_B",
      "ifcProperties": [
        {
          "propertySet": "Pset_SlabCommon",
          "propertyName": "IsExternal",
          "valueType": "IFCBOOLEAN",
          "value": false,
          "lexicalValue": ".F.",
          "unit": null
        }
      ]
    },
    {
      "type": "HumanMadeObject",
      "id": "https://example.org/pilots/venaria/managed_objects/SYN-OBJECT-0001",
      "identifier": "SYN_GAM_EXT_Wall_X1",
      "alternativeIdentifiers": [
        "SYN-OBJECT-0001"
      ],
      "title": "SYN_GAM_EXT_Wall_X1",
      "hdtoType": "hdto:HC3_Tangible_Heritage_Entity",
      "currentLocation": "https://example.org/pilots/venaria/spaces/L1-SYN0003",
      "objectType": "https://example.org/pilots/venaria/classifications/HMD-901"
    },
    {
      "id": "https://example.org/pilots/venaria/classifications/HMD-901",
      "skosType": "Concept",
      "prefLabel": {
        "en": "Synthetic partition"
      },
      "notation": "SynPartition",
      "note": [
        "Source status: role SYN_TERM_ROLE; individual approval NO; production active NO."
      ]
    },
    {
      "id": "https://example.org/pilots/venaria/classifications/HMD-902",
      "skosType": "Concept",
      "prefLabel": {
        "en": "Synthetic stair"
      },
      "notation": "SynStair",
      "note": [
        "Source status: role SYN_TERM_ROLE; individual approval NO; production active NO."
      ]
    },
    {
      "id": "https://example.org/pilots/venaria/classifications/HMD-903",
      "skosType": "Concept",
      "prefLabel": {
        "en": "Synthetic floor"
      },
      "notation": "SynFloor",
      "note": [
        "Source status: role SYN_TERM_ROLE; individual approval NO; production active NO."
      ]
    },
    {
      "id": "https://example.org/pilots/venaria/families/SYN-FAMILY-0001",
      "skosType": "Concept",
      "prefLabel": "SYN_GAM_EXT_Wall_01",
      "notation": "SYN-FAMILY-0001",
      "note": [
        "Source status: REFERENCE; SYN_DRAFT_STATUS_A."
      ],
      "relatedMatch": [
        "https://example.org/pilots/venaria/classifications/HMD-901"
      ]
    },
    {
      "id": "https://example.org/pilots/venaria/types/SYN-TYPE-0001",
      "skosType": "Concept",
      "prefLabel": "SYN_REF_TYPE",
      "notation": "SYN-TYPE-0001",
      "broadMatch": [
        "https://example.org/pilots/venaria/families/SYN-FAMILY-0001"
      ],
      "note": [
        "Source status: SYN_TYPE_ROLE; SYN_DRAFT_STATUS_B."
      ]
    }
  ]
}

```

#### jsonld
```jsonld
{
  "@context": "https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/pilots/venaria/heritage-bundle/context.jsonld",
  "graph": [
    {
      "type": "Feature",
      "id": "https://example.org/pilots/venaria/spaces/L1-SYN0001",
      "geometry": null,
      "properties": {
        "choType": "HumanMadeObject",
        "hdtoType": "hdto:HC3_Tangible_Heritage_Entity",
        "identifier": "SYN-ALP-L1-0001",
        "title": "Sala di Prova",
        "alternativeIdentifiers": [
          "R1",
          "L1-SYN0001"
        ],
        "parentBuilding": "https://example.org/pilots/venaria/building/ALP",
        "alternativeTitles": [
          {
            "value": "Test Hall",
            "language": "en"
          }
        ],
        "floorLevel": "Example main level",
        "historicalNames": [
          {
            "name": "Sala di Prova",
            "source": "SYN-MAP-A"
          }
        ]
      }
    },
    {
      "type": "Feature",
      "id": "https://example.org/pilots/venaria/spaces/L1-SYN0002",
      "geometry": null,
      "properties": {
        "choType": "HumanMadeObject",
        "hdtoType": "hdto:HC3_Tangible_Heritage_Entity",
        "identifier": "SYN-BET-L1-0002",
        "title": "SYN-BET-L1-0002",
        "alternativeIdentifiers": [
          "R2",
          "L1-SYN0002"
        ],
        "parentBuilding": "https://example.org/pilots/venaria/building/BET"
      }
    },
    {
      "type": "Feature",
      "id": "https://example.org/pilots/venaria/spaces/L1-SYN0003",
      "geometry": null,
      "properties": {
        "choType": "HumanMadeObject",
        "hdtoType": "hdto:HC3_Tangible_Heritage_Entity",
        "identifier": "SYN-GAM-L1-0003",
        "title": "SYN-GAM-L1-0003",
        "alternativeIdentifiers": [
          "007",
          "L1-SYN0003"
        ],
        "parentBuilding": "https://example.org/pilots/venaria/building/GAM",
        "floorLevel": "Example ground level"
      }
    },
    {
      "type": "Feature",
      "id": "https://example.org/pilots/venaria/historical_spaces/9001",
      "geometry": null,
      "properties": {
        "crmType": "crm:E53_Place",
        "identifier": "9001",
        "name": "Sala di prova storica",
        "mappingConfidence": "unconfirmed",
        "currentEquivalent": "https://example.org/pilots/venaria/spaces/L1-SYN0001"
      }
    },
    {
      "type": "Feature",
      "id": "https://example.org/pilots/venaria/historical_spaces/9002",
      "geometry": null,
      "properties": {
        "crmType": "crm:E53_Place",
        "identifier": "9002",
        "name": "Loggia di esempio",
        "mappingConfidence": "unconfirmed",
        "currentEquivalent": "https://example.org/pilots/venaria/spaces/L1-SYN0002"
      }
    },
    {
      "provType": "Entity",
      "id": "https://example.org/pilots/venaria/photographs/SYN-INV-000001",
      "identifier": "SYN-INV-000001",
      "mediaType": "image/jpeg",
      "crmdigType": "crmdig:D9_Data_Object",
      "hdtoType": "hdto:HC7_Digital_Audiovisual_Object",
      "archivalContext": "https://example.org/pilots/venaria/historical_spaces/9001"
    },
    {
      "provType": "Entity",
      "id": "https://example.org/pilots/venaria/photographs/SYN-INV-000002",
      "identifier": "SYN-INV-000002",
      "mediaType": "image/jpeg",
      "crmdigType": "crmdig:D9_Data_Object",
      "hdtoType": "hdto:HC7_Digital_Audiovisual_Object",
      "archivalContext": "https://example.org/pilots/venaria/historical_spaces/9001"
    },
    {
      "provType": "Entity",
      "id": "https://example.org/pilots/venaria/photographs/SYN-INV-000003",
      "identifier": "SYN-INV-000003",
      "mediaType": "image/jpeg",
      "crmdigType": "crmdig:D9_Data_Object",
      "hdtoType": "hdto:HC7_Digital_Audiovisual_Object",
      "archivalContext": "https://example.org/pilots/venaria/historical_spaces/9002"
    },
    {
      "provType": "Entity",
      "id": "https://example.org/pilots/venaria/documents/syn-doc-0001",
      "identifier": "SYN-REC-0001",
      "crmdigType": "crmdig:D9_Data_Object",
      "hdtoType": "hdto:HC5_Digital_Representation",
      "archivalContext": "https://example.org/pilots/venaria/historical_spaces/9001"
    },
    {
      "type": "SourceCarrier",
      "id": "https://example.org/pilots/venaria/documents/syn-doc-0002",
      "crmType": "crm:E22_Human-Made_Object",
      "title": "syn-doc-0002"
    },
    {
      "type": "SourceCarrier",
      "id": "https://example.org/pilots/venaria/documents/syn-doc-0003",
      "crmType": "crm:E22_Human-Made_Object",
      "title": "syn-doc-0003"
    },
    {
      "type": "HistoricalStatement",
      "id": "https://example.org/pilots/venaria/documentary_claims/SYN-REL-0001",
      "statementType": "synthetic index relation",
      "sourceRecord": "https://example.org/pilots/venaria/documents/syn-doc-0002",
      "confidence": "unconfirmed",
      "describedObject": "https://example.org/pilots/venaria/historical_spaces/9002",
      "datePeriod": "1990-01-02"
    },
    {
      "type": "HistoricalStatement",
      "id": "https://example.org/pilots/venaria/documentary_claims/SYN-REL-0002",
      "statementType": "synthetic index relation",
      "sourceRecord": "https://example.org/pilots/venaria/documents/syn-doc-0003",
      "confidence": "unconfirmed",
      "describedObject": "https://example.org/pilots/venaria/historical_spaces/9002",
      "datePeriod": "1991-03-04"
    },
    {
      "provType": "Entity",
      "id": "https://example.org/pilots/venaria/hbim_elements/SynGuid000000000000001",
      "identifier": "SynGuid000000000000001",
      "crmdigType": "crmdig:D9_Data_Object",
      "hdtoType": "hdto:HC5_Digital_Representation",
      "ifcGlobalId": "SynGuid000000000000001",
      "ifcClass": "IFCSTAIR",
      "ifcStepId": "2011",
      "ifcTag": "902001",
      "modelIdentifier": "SYN-MODEL-EXAMPLE_Complete",
      "modelSha256": "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef",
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
    },
    {
      "provType": "Entity",
      "id": "https://example.org/pilots/venaria/hbim_elements/SynGuid000000000000002",
      "identifier": "SynGuid000000000000002",
      "crmdigType": "crmdig:D9_Data_Object",
      "hdtoType": "hdto:HC5_Digital_Representation",
      "ifcGlobalId": "SynGuid000000000000002",
      "ifcClass": "IFCSLAB",
      "ifcStepId": "2012",
      "ifcTag": "902002",
      "modelIdentifier": "SYN-MODEL-EXAMPLE_Complete",
      "modelSha256": "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef",
      "sourceCategory": "Floors",
      "sourceFamilyName": "Floor",
      "sourceTypeName": "SYN_Floor_Type_B",
      "ifcProperties": [
        {
          "propertySet": "Pset_SlabCommon",
          "propertyName": "IsExternal",
          "valueType": "IFCBOOLEAN",
          "value": false,
          "lexicalValue": ".F.",
          "unit": null
        }
      ]
    },
    {
      "type": "HumanMadeObject",
      "id": "https://example.org/pilots/venaria/managed_objects/SYN-OBJECT-0001",
      "identifier": "SYN_GAM_EXT_Wall_X1",
      "alternativeIdentifiers": [
        "SYN-OBJECT-0001"
      ],
      "title": "SYN_GAM_EXT_Wall_X1",
      "hdtoType": "hdto:HC3_Tangible_Heritage_Entity",
      "currentLocation": "https://example.org/pilots/venaria/spaces/L1-SYN0003",
      "objectType": "https://example.org/pilots/venaria/classifications/HMD-901"
    },
    {
      "id": "https://example.org/pilots/venaria/classifications/HMD-901",
      "skosType": "Concept",
      "prefLabel": {
        "en": "Synthetic partition"
      },
      "notation": "SynPartition",
      "note": [
        "Source status: role SYN_TERM_ROLE; individual approval NO; production active NO."
      ]
    },
    {
      "id": "https://example.org/pilots/venaria/classifications/HMD-902",
      "skosType": "Concept",
      "prefLabel": {
        "en": "Synthetic stair"
      },
      "notation": "SynStair",
      "note": [
        "Source status: role SYN_TERM_ROLE; individual approval NO; production active NO."
      ]
    },
    {
      "id": "https://example.org/pilots/venaria/classifications/HMD-903",
      "skosType": "Concept",
      "prefLabel": {
        "en": "Synthetic floor"
      },
      "notation": "SynFloor",
      "note": [
        "Source status: role SYN_TERM_ROLE; individual approval NO; production active NO."
      ]
    },
    {
      "id": "https://example.org/pilots/venaria/families/SYN-FAMILY-0001",
      "skosType": "Concept",
      "prefLabel": "SYN_GAM_EXT_Wall_01",
      "notation": "SYN-FAMILY-0001",
      "note": [
        "Source status: REFERENCE; SYN_DRAFT_STATUS_A."
      ],
      "relatedMatch": [
        "https://example.org/pilots/venaria/classifications/HMD-901"
      ]
    },
    {
      "id": "https://example.org/pilots/venaria/types/SYN-TYPE-0001",
      "skosType": "Concept",
      "prefLabel": "SYN_REF_TYPE",
      "notation": "SYN-TYPE-0001",
      "broadMatch": [
        "https://example.org/pilots/venaria/families/SYN-FAMILY-0001"
      ],
      "note": [
        "Source status: SYN_TYPE_ROLE; SYN_DRAFT_STATUS_B."
      ]
    }
  ]
}
```

#### ttl
```ttl
@prefix crm: <http://www.cidoc-crm.org/cidoc-crm/> .
@prefix crmdig: <http://www.cidoc-crm.org/extensions/crmdig/> .
@prefix dct: <http://purl.org/dc/terms/> .
@prefix geojson: <https://purl.org/geojson/vocab#> .
@prefix hbim: <https://ogcincubator.github.io/bblocks-heritage/vocab/hbim#> .
@prefix hdto: <http://isl.ics.forth.gr/ontology/echoes/> .
@prefix prov: <http://www.w3.org/ns/prov#> .
@prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .
@prefix skos: <http://www.w3.org/2004/02/skos/core#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

<https://example.org/pilots/venaria/classifications/HMD-902> a skos:Concept ;
    skos:notation "SynStair" ;
    skos:note "Source status: role SYN_TERM_ROLE; individual approval NO; production active NO." ;
    skos:prefLabel "Synthetic stair"@en .

<https://example.org/pilots/venaria/classifications/HMD-903> a skos:Concept ;
    skos:notation "SynFloor" ;
    skos:note "Source status: role SYN_TERM_ROLE; individual approval NO; production active NO." ;
    skos:prefLabel "Synthetic floor"@en .

<https://example.org/pilots/venaria/documentary_claims/SYN-REL-0001> a crm:E13_Attribute_Assignment ;
    crm:P140_assigned_attribute_to <https://example.org/pilots/venaria/historical_spaces/9002> ;
    crm:P16_used_specific_object <https://example.org/pilots/venaria/documents/syn-doc-0002> ;
    crm:P2_has_type "synthetic index relation" ;
    crm:P3_has_note "unconfirmed" ;
    crm:P4_has_time-span "1990-01-02" .

<https://example.org/pilots/venaria/documentary_claims/SYN-REL-0002> a crm:E13_Attribute_Assignment ;
    crm:P140_assigned_attribute_to <https://example.org/pilots/venaria/historical_spaces/9002> ;
    crm:P16_used_specific_object <https://example.org/pilots/venaria/documents/syn-doc-0003> ;
    crm:P2_has_type "synthetic index relation" ;
    crm:P3_has_note "unconfirmed" ;
    crm:P4_has_time-span "1991-03-04" .

<https://example.org/pilots/venaria/documents/syn-doc-0001> a hdto:HC5_Digital_Representation,
        crmdig:D9_Data_Object,
        prov:Entity ;
    dct:relation <https://example.org/pilots/venaria/historical_spaces/9001> ;
    crm:P1_is_identified_by "SYN-REC-0001" .

<https://example.org/pilots/venaria/hbim_elements/SynGuid000000000000001> a hdto:HC5_Digital_Representation,
        crmdig:D9_Data_Object,
        prov:Entity ;
    crm:P1_is_identified_by "SynGuid000000000000001" ;
    hbim:ifcClass "IFCSTAIR" ;
    hbim:ifcGlobalId "SynGuid000000000000001" ;
    hbim:ifcProperty [ hbim:lexicalValue ".F." ;
            hbim:propertyName "IsExternal" ;
            hbim:propertySet "Pset_StairCommon" ;
            hbim:value false ;
            hbim:valueType "IFCBOOLEAN" ],
        [ hbim:lexicalValue "150." ;
            hbim:propertyName "RiserHeight" ;
            hbim:propertySet "Pset_StairCommon" ;
            hbim:unit "mm" ;
            hbim:value 1.5e+02 ;
            hbim:valueType "IFCPOSITIVELENGTHMEASURE" ],
        [ hbim:lexicalValue "4." ;
            hbim:propertyName "NumberOfRiser" ;
            hbim:propertySet "Pset_StairCommon" ;
            hbim:unit "1" ;
            hbim:value 4 ;
            hbim:valueType "IFCCOUNTMEASURE" ] ;
    hbim:ifcStepId "2011" ;
    hbim:ifcTag "902001" ;
    hbim:modelIdentifier "SYN-MODEL-EXAMPLE_Complete" ;
    hbim:modelSha256 "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef" ;
    hbim:sourceCategory "Stairs" ;
    hbim:sourceFamilyName "Stair" ;
    hbim:sourceTypeName "SYN_Stair_Type_A" .

<https://example.org/pilots/venaria/hbim_elements/SynGuid000000000000002> a hdto:HC5_Digital_Representation,
        crmdig:D9_Data_Object,
        prov:Entity ;
    crm:P1_is_identified_by "SynGuid000000000000002" ;
    hbim:ifcClass "IFCSLAB" ;
    hbim:ifcGlobalId "SynGuid000000000000002" ;
    hbim:ifcProperty [ hbim:lexicalValue ".F." ;
            hbim:propertyName "IsExternal" ;
            hbim:propertySet "Pset_SlabCommon" ;
            hbim:value false ;
            hbim:valueType "IFCBOOLEAN" ] ;
    hbim:ifcStepId "2012" ;
    hbim:ifcTag "902002" ;
    hbim:modelIdentifier "SYN-MODEL-EXAMPLE_Complete" ;
    hbim:modelSha256 "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef" ;
    hbim:sourceCategory "Floors" ;
    hbim:sourceFamilyName "Floor" ;
    hbim:sourceTypeName "SYN_Floor_Type_B" .

<https://example.org/pilots/venaria/managed_objects/SYN-OBJECT-0001> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E22_Human-Made_Object ;
    crm:P102_has_title "SYN_GAM_EXT_Wall_X1" ;
    crm:P1_is_identified_by "SYN-OBJECT-0001",
        "SYN_GAM_EXT_Wall_X1" ;
    crm:P2_has_type <https://example.org/pilots/venaria/classifications/HMD-901> ;
    crm:P53_has_former_or_current_location <https://example.org/pilots/venaria/spaces/L1-SYN0003> .

<https://example.org/pilots/venaria/photographs/SYN-INV-000001> a hdto:HC7_Digital_Audiovisual_Object,
        crmdig:D9_Data_Object,
        prov:Entity ;
    dct:format "image/jpeg" ;
    dct:relation <https://example.org/pilots/venaria/historical_spaces/9001> ;
    crm:P1_is_identified_by "SYN-INV-000001" .

<https://example.org/pilots/venaria/photographs/SYN-INV-000002> a hdto:HC7_Digital_Audiovisual_Object,
        crmdig:D9_Data_Object,
        prov:Entity ;
    dct:format "image/jpeg" ;
    dct:relation <https://example.org/pilots/venaria/historical_spaces/9001> ;
    crm:P1_is_identified_by "SYN-INV-000002" .

<https://example.org/pilots/venaria/photographs/SYN-INV-000003> a hdto:HC7_Digital_Audiovisual_Object,
        crmdig:D9_Data_Object,
        prov:Entity ;
    dct:format "image/jpeg" ;
    dct:relation <https://example.org/pilots/venaria/historical_spaces/9002> ;
    crm:P1_is_identified_by "SYN-INV-000003" .

<https://example.org/pilots/venaria/types/SYN-TYPE-0001> a skos:Concept ;
    skos:broadMatch <https://example.org/pilots/venaria/families/SYN-FAMILY-0001> ;
    skos:notation "SYN-TYPE-0001" ;
    skos:note "Source status: SYN_TYPE_ROLE; SYN_DRAFT_STATUS_B." ;
    skos:prefLabel "SYN_REF_TYPE" .

<https://example.org/pilots/venaria/documents/syn-doc-0002> a crm:E22_Human-Made_Object,
        crm:E31_Document ;
    crm:P102_has_title "syn-doc-0002" .

<https://example.org/pilots/venaria/documents/syn-doc-0003> a crm:E22_Human-Made_Object,
        crm:E31_Document ;
    crm:P102_has_title "syn-doc-0003" .

<https://example.org/pilots/venaria/families/SYN-FAMILY-0001> a skos:Concept ;
    skos:notation "SYN-FAMILY-0001" ;
    skos:note "Source status: REFERENCE; SYN_DRAFT_STATUS_A." ;
    skos:prefLabel "SYN_GAM_EXT_Wall_01" ;
    skos:relatedMatch <https://example.org/pilots/venaria/classifications/HMD-901> .

<https://example.org/pilots/venaria/spaces/L1-SYN0001> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E22_Human-Made_Object,
        geojson:Feature ;
    crm:P102_has_title "Sala di Prova",
        "Test Hall"@en ;
    crm:P1_is_identified_by "[{\"name\":\"Sala di Prova\",\"source\":\"SYN-MAP-A\"}]"^^rdf:JSON,
        "Example main level",
        "L1-SYN0001",
        "R1",
        "SYN-ALP-L1-0001" ;
    crm:P46i_forms_part_of <https://example.org/pilots/venaria/building/ALP> .

<https://example.org/pilots/venaria/spaces/L1-SYN0002> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E22_Human-Made_Object,
        geojson:Feature ;
    crm:P102_has_title "SYN-BET-L1-0002" ;
    crm:P1_is_identified_by "L1-SYN0002",
        "R2",
        "SYN-BET-L1-0002" ;
    crm:P46i_forms_part_of <https://example.org/pilots/venaria/building/BET> .

<https://example.org/pilots/venaria/spaces/L1-SYN0003> a hdto:HC3_Tangible_Heritage_Entity,
        crm:E22_Human-Made_Object,
        geojson:Feature ;
    crm:P102_has_title "SYN-GAM-L1-0003" ;
    crm:P1_is_identified_by "007",
        "Example ground level",
        "L1-SYN0003",
        "SYN-GAM-L1-0003" ;
    crm:P46i_forms_part_of <https://example.org/pilots/venaria/building/GAM> .

<https://example.org/pilots/venaria/classifications/HMD-901> a skos:Concept ;
    skos:notation "SynPartition" ;
    skos:note "Source status: role SYN_TERM_ROLE; individual approval NO; production active NO." ;
    skos:prefLabel "Synthetic partition"@en .

<https://example.org/pilots/venaria/historical_spaces/9001> a crm:E53_Place,
        geojson:Feature ;
    rdfs:label "Sala di prova storica" ;
    crm:P1_is_identified_by "9001" ;
    crm:P3_has_note "unconfirmed" ;
    crm:P89_falls_within <https://example.org/pilots/venaria/spaces/L1-SYN0001> .

<https://example.org/pilots/venaria/historical_spaces/9002> a crm:E53_Place,
        geojson:Feature ;
    rdfs:label "Loggia di esempio" ;
    crm:P1_is_identified_by "9002" ;
    crm:P3_has_note "unconfirmed" ;
    crm:P89_falls_within <https://example.org/pilots/venaria/spaces/L1-SYN0002> .


```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: Venaria pilot heritage bundle
description: 'Container for the heritage-register records derived from the Venaria
  pilot exchange dataset: a

  JSON-LD `@graph` whose members are instances of existing blocks (and SKOS concepts).


  Each member is routed to its block by an explicit discriminator (`type`, `hdtoType`,
  `skosType`, or the

  presence of IFC fields), so a member that declares itself, say, an audiovisual resource
  must be a valid

  audiovisual resource. A member that matches no discriminator is rejected.

  '
type: object
required:
- graph
properties:
  graph:
    type: array
    description: Current spaces, historical places, archival photographs and documents,
      documentary claims, HBIM elements, managed objects and classification terms,
      each valid against its own block.
    items:
      anyOf:
      - allOf:
        - type: object
          required:
          - type
          - properties
          properties:
            type:
              const: Feature
            properties:
              type: object
              required:
              - choType
        - $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/architectural-space/schema.yaml
      - allOf:
        - type: object
          required:
          - type
          - properties
          properties:
            type:
              const: Feature
            properties:
              type: object
              anyOf:
              - required:
                - mappingConfidence
              - required:
                - crmType
                properties:
                  crmType:
                    const: crm:E53_Place
        - $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/historical-place/schema.yaml
      - allOf:
        - type: object
          required:
          - hdtoType
          properties:
            hdtoType:
              const: hdto:HC7_Digital_Audiovisual_Object
        - $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/audiovisual-resource/schema.yaml
      - allOf:
        - type: object
          required:
          - hdtoType
          properties:
            hdtoType:
              const: hdto:HC5_Digital_Representation
          anyOf:
          - required:
            - ifcGlobalId
          - required:
            - ifcClass
        - $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/hbim-element/schema.yaml
      - allOf:
        - type: object
          required:
          - hdtoType
          properties:
            hdtoType:
              const: hdto:HC5_Digital_Representation
          not:
            anyOf:
            - required:
              - ifcGlobalId
            - required:
              - ifcClass
        - $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/digital-representation/schema.yaml
      - allOf:
        - type: object
          required:
          - type
          properties:
            type:
              const: SourceCarrier
        - $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/source-carrier/schema.yaml
      - allOf:
        - type: object
          required:
          - type
          properties:
            type:
              const: HistoricalStatement
        - $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/historical-statement/schema.yaml
      - allOf:
        - type: object
          required:
          - type
          properties:
            type:
              const: HumanMadeObject
        - $ref: https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/human-made-object/schema.yaml
      - allOf:
        - $ref: https://ogcincubator.github.io/bblocks-skos/build/annotated/skos/concept/schema.yaml
        - required:
          - skosType
    x-jsonld-id: '@graph'
x-bblocks-metadata:
  itemIdentifier: ogc.heritage.pilots.venaria.heritage-bundle
  register: https://ogcincubator.github.io/bblocks-heritage/build/register.json
  version: '0.1'
  dateOfLastChange: '2026-12-09'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/pilots/venaria/heritage-bundle/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/pilots/venaria/heritage-bundle/schema.yaml)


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
    "topology": {
      "@context": {
        "references": {
          "@id": "topo:relatedFeatures",
          "@type": "@id",
          "@container": "@list"
        },
        "directed_references": {
          "@id": "topo:directedReferences",
          "@container": "@list"
        },
        "relationships": {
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
            "length": "dct:extent",
            "role": {
              "@id": "prof:hasRole",
              "@type": "@id"
            },
            "conformsTo": {
              "@id": "dct:conformsTo",
              "@type": "@id"
            }
          },
          "@id": "topo:relatedFeatures",
          "@type": "@id",
          "@container": "@list"
        }
      },
      "@type": "@id",
      "@id": "geojson:topology"
    },
    "HeritageObject": "crm:E19_Physical_Object",
    "HumanMadeObject": "crm:E22_Human-Made_Object",
    "NaturalSpecimen": "crm:E20_Biological_Object",
    "hdtoType": {
      "@id": "rdf:type",
      "@type": "@id"
    },
    "identifier": "crm:P1_is_identified_by",
    "dimensions": "dct:extent",
    "culturalSignificance": "dct:description",
    "theme": {
      "@id": "dct:subject",
      "@type": "@id",
      "@container": "@set"
    },
    "title": "crm:P102_has_title",
    "alternativeIdentifiers": {
      "@id": "crm:P1_is_identified_by",
      "@container": "@set"
    },
    "alternativeTitles": {
      "@id": "crm:P102_has_title",
      "@container": "@set",
      "@context": {
        "value": "@value",
        "language": "@language"
      }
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
    "Collection": "skos:Collection",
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
    "isAbout": {
      "@id": "crm:P129_is_about",
      "@type": "@id"
    },
    "archivalContext": {
      "@id": "dct:relation",
      "@type": "@id"
    },
    "mediaType": "dct:format",
    "url": {
      "@id": "dcat:accessURL",
      "@type": "@id"
    },
    "crmdigType": {
      "@id": "rdf:type",
      "@type": "@id"
    },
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
        "value": "hbim:value",
        "lexicalValue": "hbim:lexicalValue",
        "unit": "hbim:unit"
      },
      "@id": "hbim:ifcProperty",
      "@container": "@set"
    },
    "SourceCarrier": "crm:E31_Document",
    "crmType": {
      "@id": "rdf:type",
      "@type": "@id"
    },
    "carrierType": {
      "@id": "crm:P2_has_type",
      "@type": "@id"
    },
    "datePeriod": "crm:P4_has_time-span",
    "repository": "crm:P50_has_current_keeper",
    "archivalCode": "crm:P1_is_identified_by",
    "collection": "dct:isPartOf",
    "physicalFormat": "crm:P3_has_note",
    "condition": "crm:P44_has_condition",
    "documentsObject": {
      "@id": "crm:P70_documents",
      "@type": "@id"
    },
    "HistoricalStatement": "crm:E13_Attribute_Assignment",
    "statementType": "crm:P2_has_type",
    "statement": {
      "@id": "crm:P141_assigned",
      "@type": "@json"
    },
    "describedObject": {
      "@id": "crm:P140_assigned_attribute_to",
      "@type": "@id"
    },
    "sourceRecord": {
      "@id": "crm:P16_used_specific_object",
      "@type": "@id"
    },
    "evidenceLocator": {
      "@id": "oa:hasBody",
      "@type": "@json"
    },
    "reviewer": {
      "@id": "prov:wasAttributedTo",
      "@type": "@id"
    },
    "confidence": "crm:P3_has_note",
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
    "ConceptScheme": "skos:ConceptScheme",
    "Concept": "skos:Concept",
    "OrderedCollection": "skos:OrderedCollection",
    "skosType": "@type",
    "prefLabel": {
      "@id": "skos:prefLabel",
      "@container": "@language"
    },
    "altLabel": {
      "@id": "skos:altLabel",
      "@container": "@language"
    },
    "notation": {
      "@id": "skos:notation",
      "@container": "@language"
    },
    "note": {
      "@id": "skos:note",
      "@container": "@language"
    },
    "changeNote": {
      "@id": "skos:changeNote",
      "@container": "@language"
    },
    "definition": {
      "@id": "skos:definition",
      "@container": "@language"
    },
    "editorialNote": {
      "@id": "skos:editorialNote",
      "@container": "@language"
    },
    "example": {
      "@id": "skos:example",
      "@container": "@language"
    },
    "historyNote": {
      "@id": "skos:historyNote",
      "@container": "@language"
    },
    "scopeNote": {
      "@id": "skos:scopeNote",
      "@container": "@language"
    },
    "closeMatch": {
      "@id": "skos:closeMatch",
      "@type": "@id"
    },
    "exactMatch": {
      "@id": "skos:exactMatch",
      "@type": "@id"
    },
    "broadMatch": {
      "@id": "skos:broadMatch",
      "@type": "@id"
    },
    "narrowMatch": {
      "@id": "skos:narrowMatch",
      "@type": "@id"
    },
    "relatedMatch": {
      "@id": "skos:relatedMatch",
      "@type": "@id"
    },
    "topConceptOf": {
      "@context": {
        "concepts": {
          "@reverse": "skos:inScheme",
          "@type": "@id"
        },
        "topConcepts": {
          "@id": "skos:hasTopConcept",
          "@type": "@id"
        }
      },
      "@id": "skos:topConceptOf",
      "@type": "@id"
    },
    "inScheme": {
      "@context": {
        "concepts": {
          "@reverse": "skos:inScheme",
          "@type": "@id"
        },
        "topConcepts": {
          "@id": "skos:hasTopConcept",
          "@type": "@id"
        }
      },
      "@id": "skos:inScheme",
      "@type": "@id"
    },
    "broaderConcepts": {
      "@id": "skos:broaderConcepts",
      "@type": "@id"
    },
    "narrowerConcepts": {
      "@id": "skos:narrowerConcepts",
      "@type": "@id"
    },
    "relatedConcepts": {
      "@id": "skos:relatedConcepts",
      "@type": "@id"
    },
    "collections": {
      "@context": {
        "members": {
          "@id": "skos:members",
          "@type": "@id"
        }
      },
      "@id": "skos:collections",
      "@type": "@id"
    },
    "graph": "@graph",
    "Arc": "geojson:Arc",
    "ArcWithCenter": "geojson:ArcWithCenter",
    "ArcByChord": "geojson:ArcByChord",
    "CircleByCenter": "geojson:CircleByCenter",
    "CubicSpline": "geojson:CubicSpline",
    "radius": "geojson:radius",
    "arcLength": "geojson:arcLength",
    "startTangentVector": "geojson:startTangentVector",
    "endTangentVector": "geojson:endTangentVector",
    "ref": {
      "@id": "topo:ref",
      "@type": "@id"
    },
    "orientation": "topo:orientation",
    "Edge": "topo:Edge",
    "Face": "topo:Face",
    "Ring": "topo:Ring",
    "Shell": "topo:Shell",
    "Solid": "topo:Solid",
    "AggregateSolid": "topo:AggregateSolid",
    "AggregatePolygon": "topo:AggregatePolygon",
    "rings": {
      "@id": "topo:rings",
      "@container": "@list"
    },
    "shells": {
      "@id": "topo:shells",
      "@container": "@list"
    },
    "faces": {
      "@id": "topo:faces",
      "@container": "@list"
    },
    "memberList": {
      "@id": "skos:memberList",
      "@type": "@id",
      "@container": "@list"
    },
    "geojson": "https://purl.org/geojson/vocab#",
    "rdfs": "http://www.w3.org/2000/01/rdf-schema#",
    "oa": "http://www.w3.org/ns/oa#",
    "dct": "http://purl.org/dc/terms/",
    "owlTime": "http://www.w3.org/2006/time#",
    "xsd": "http://www.w3.org/2001/XMLSchema#",
    "crm": "http://www.cidoc-crm.org/cidoc-crm/",
    "rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#",
    "hdto": "http://isl.ics.forth.gr/ontology/echoes/",
    "topo": "https://purl.org/geojson/topo#",
    "prof": "http://www.w3.org/ns/dx/prof/",
    "prov": "http://www.w3.org/ns/prov#",
    "owl": "http://www.w3.org/2002/07/owl#",
    "foaf": "http://xmlns.com/foaf/0.1/",
    "schema": "https://schema.org/",
    "wfprov": "http://purl.org/wf4ever/wfprov#",
    "wfdesc": "http://purl.org/wf4ever/wfdesc#",
    "wf4ever": "http://purl.org/wf4ever/wf4ever#",
    "dcat": "http://www.w3.org/ns/dcat#",
    "crmdig": "http://www.cidoc-crm.org/extensions/crmdig/",
    "hbim": "https://ogcincubator.github.io/bblocks-heritage/vocab/hbim#",
    "skos": "http://www.w3.org/2004/02/skos/core#",
    "choType": "@type",
    "parentBuilding": {
      "@id": "crm:P46i_forms_part_of",
      "@type": "@id"
    },
    "partOf": {
      "@id": "crm:P89_falls_within",
      "@type": "@id"
    },
    "historicalNames": {
      "@id": "crm:P1_is_identified_by",
      "@type": "@json"
    },
    "floorLevel": "crm:P1_is_identified_by",
    "bayCode": "crm:P1_is_identified_by",
    "accessibilityStatus": "crm:P44_has_condition",
    "area": "dct:extent",
    "originalFunction": {
      "@id": "crm:P103_was_intended_for",
      "@type": "@id"
    },
    "ifcSpaceRef": "crm:P1_is_identified_by",
    "placeType": {
      "@id": "crm:P2_has_type",
      "@type": "@id"
    },
    "sameAs": {
      "@id": "owl:sameAs",
      "@type": "@id"
    },
    "historicalSource": {
      "@id": "crm:P70i_is_documented_in",
      "@type": "@id"
    },
    "currentEquivalent": {
      "@id": "crm:P89_falls_within",
      "@type": "@id"
    },
    "mappingConfidence": "crm:P3_has_note",
    "@version": 1.1
  }
}
```

You can find the full JSON-LD context here:
[context.jsonld](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/pilots/venaria/heritage-bundle/context.jsonld)


# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-heritage](https://github.com/ogcincubator/bblocks-heritage)
* Path: `_sources/pilots/venaria/heritage-bundle`

